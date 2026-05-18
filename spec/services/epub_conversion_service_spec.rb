require "rails_helper"

RSpec.describe EpubConversionService do
  let(:user) { User.create!(email: "user@example.com", password: "senha123") }
  let(:conversion) do
    Conversion.new(user: user, original_filename: "exemplo.pdf").tap do |record|
      record.input_file.attach(
        io: File.open(Rails.root.join("spec/fixtures/files/exemplo.pdf")),
        filename: "exemplo.pdf",
        content_type: "application/pdf"
      )
      record.save!
    end
  end

  it "converte e anexa arquivo EPUB" do
    status = instance_double(Process::Status, success?: true)
    allow(Open3).to receive(:capture3) do |_command, _input_path, output_path|
      File.binwrite(output_path, "epub")
      ["", "", status]
    end

    described_class.new(conversion).call

    expect(conversion.reload.status).to eq("converted")
    expect(conversion.converted_file).to be_attached
    expect(conversion.converted_filename).to eq("exemplo.epub")
  end

  it "marca falha quando ebook-convert nao existe" do
    allow(Open3).to receive(:capture3).and_raise(Errno::ENOENT)

    expect {
      described_class.new(conversion).call
    }.to raise_error(EpubConversionService::CalibreNotInstalledError)

    expect(conversion.reload.status).to eq("failed")
    expect(conversion.error_message).to eq("Calibre/ebook-convert nao encontrado.")
  end
end
