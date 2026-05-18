require "open3"
require "tempfile"

class EpubConversionService
  class CalibreNotInstalledError < StandardError; end
  class ConversionFailedError < StandardError; end

  EPUB_CONTENT_TYPE = "application/epub+zip"

  def initialize(conversion, converter_path: "ebook-convert")
    @conversion = conversion
    @converter_path = converter_path
  end

  def call
    conversion.input_file.open do |input|
      Tempfile.create([output_basename, ".epub"], binmode: true) do |output|
        run_converter(input.path, output.path)
        attach_output(output)
      end
    end

    conversion.update!(
      status: "converted",
      converted_filename: output_filename,
      error_message: nil
    )

    conversion
  rescue CalibreNotInstalledError
    fail_conversion!("Calibre/ebook-convert nao encontrado.")
    raise
  rescue ConversionFailedError => error
    fail_conversion!(error.message)
    raise
  end

  private

  attr_reader :conversion, :converter_path

  def run_converter(input_path, output_path)
    stdout, stderr, status = Open3.capture3(converter_path, input_path, output_path)
    return if status.success?

    message = stderr.presence || stdout.presence || "Falha ao converter arquivo para EPUB."
    raise ConversionFailedError, message
  rescue Errno::ENOENT
    raise CalibreNotInstalledError
  end

  def attach_output(output)
    output.rewind
    conversion.converted_file.attach(
      io: output,
      filename: output_filename,
      content_type: EPUB_CONTENT_TYPE
    )
  end

  def fail_conversion!(message)
    conversion.update!(status: "failed", error_message: message)
  end

  def output_basename
    File.basename(conversion.original_filename.to_s, ".*").presence || "kindle-converter"
  end

  def output_filename
    "#{output_basename}.epub"
  end
end
