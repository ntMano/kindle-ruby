require "rails_helper"

RSpec.describe "Download de EPUB", type: :request do
  let(:user) { User.create!(email: "user@example.com", password: "senha123") }
  let(:conversion) do
    Conversion.new(
      user: user,
      original_filename: "exemplo.pdf",
      converted_filename: "exemplo.epub",
      status: "converted"
    ).tap do |record|
      record.input_file.attach(
        io: File.open(Rails.root.join("spec/fixtures/files/exemplo.pdf")),
        filename: "exemplo.pdf",
        content_type: "application/pdf"
      )
      record.converted_file.attach(
        io: StringIO.new("epub"),
        filename: "exemplo.epub",
        content_type: "application/epub+zip"
      )
      record.save!
    end
  end

  it "bloqueia download para usuario nao logado" do
    get download_conversion_path(conversion)

    expect(response).to redirect_to(login_path)
  end

  it "permite download do EPUB para usuario logado" do
    post login_path, params: { session: { email: user.email, password: "senha123" } }

    get download_conversion_path(conversion)

    expect(response).to have_http_status(:ok)
    expect(response.body).to eq("epub")
    expect(response.headers["Content-Disposition"]).to include("exemplo.epub")
  end

  it "bloqueia download de conversao de outro usuario" do
    other_user = User.create!(email: "other@example.com", password: "senha123")
    post login_path, params: { session: { email: other_user.email, password: "senha123" } }

    get download_conversion_path(conversion)

    expect(response).to have_http_status(:not_found)
  end
end
