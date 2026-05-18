class Conversion < ApplicationRecord
  ALLOWED_CONTENT_TYPES = [
    "application/pdf",
    "application/vnd.openxmlformats-officedocument.wordprocessingml.document"
  ].freeze

  ALLOWED_EXTENSIONS = %w[.pdf .docx].freeze

  belongs_to :user

  has_one_attached :input_file
  has_one_attached :converted_file

  validates :status, presence: true
  validates :input_file, presence: true
  validate :input_file_type_allowed

  before_validation :set_default_status

  private

  def set_default_status
    self.status = "uploaded" if status.blank?
  end

  def input_file_type_allowed
    return errors.add(:input_file, "deve ser informado") unless input_file.attached?

    extension = File.extname(input_file.filename.to_s).downcase
    return if ALLOWED_CONTENT_TYPES.include?(input_file.content_type) && ALLOWED_EXTENSIONS.include?(extension)

    errors.add(:input_file, "deve ser PDF ou DOCX")
  end
end
