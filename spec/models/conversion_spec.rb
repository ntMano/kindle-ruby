require 'rails_helper'

RSpec.describe Conversion, type: :model do
  let(:user) { User.create!(email: "user@example.com", password: "senha123") }

  it "aceita arquivo PDF" do
    conversion = described_class.new(user: user)
    conversion.input_file.attach(
      io: File.open(Rails.root.join("spec/fixtures/files/exemplo.pdf")),
      filename: "exemplo.pdf",
      content_type: "application/pdf"
    )

    expect(conversion).to be_valid
  end

  it "aceita arquivo DOCX" do
    conversion = described_class.new(user: user)
    conversion.input_file.attach(
      io: File.open(Rails.root.join("spec/fixtures/files/exemplo.docx")),
      filename: "exemplo.docx",
      content_type: "application/vnd.openxmlformats-officedocument.wordprocessingml.document"
    )

    expect(conversion).to be_valid
  end

  it "rejeita outros formatos" do
    conversion = described_class.new(user: user)
    conversion.input_file.attach(
      io: File.open(Rails.root.join("spec/fixtures/files/invalido.txt")),
      filename: "invalido.txt",
      content_type: "text/plain"
    )

    expect(conversion).not_to be_valid
    expect(conversion.errors[:input_file]).to include("deve ser PDF ou DOCX")
  end
end
