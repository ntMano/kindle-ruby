require "rails_helper"

RSpec.describe "Painel de conversao", type: :request do
  let!(:user) { User.create!(email: "user@example.com", password: "senha123") }

  it "bloqueia acesso de usuario nao logado" do
    get conversions_path

    expect(response).to redirect_to(login_path)
  end

  it "exibe o painel para usuario logado" do
    post login_path, params: { session: { email: user.email, password: "senha123" } }

    get conversions_path

    expect(response).to have_http_status(:ok)
    expect(response.body).to include("Painel de conversao")
    expect(response.body).to include("Arquivo PDF ou DOCX")
  end

  it "protege o envio do formulario" do
    post conversions_path

    expect(response).to redirect_to(login_path)
  end

  it "aceita upload de PDF para usuario logado" do
    post login_path, params: { session: { email: user.email, password: "senha123" } }
    file = fixture_file_upload("exemplo.pdf", "application/pdf")
    service = instance_double(EpubConversionService, call: true)
    allow(EpubConversionService).to receive(:new).and_return(service)

    expect {
      post conversions_path, params: { file: file }
    }.to change(Conversion, :count).by(1)

    expect(response).to redirect_to(conversions_path)
  end

  it "rejeita upload de formato invalido" do
    post login_path, params: { session: { email: user.email, password: "senha123" } }
    file = fixture_file_upload("invalido.txt", "text/plain")

    expect {
      post conversions_path, params: { file: file }
    }.not_to change(Conversion, :count)

    expect(response).to redirect_to(conversions_path)
  end

  it "informa quando o Calibre nao esta instalado" do
    post login_path, params: { session: { email: user.email, password: "senha123" } }
    file = fixture_file_upload("exemplo.pdf", "application/pdf")
    service = instance_double(EpubConversionService)
    allow(EpubConversionService).to receive(:new).and_return(service)
    allow(service).to receive(:call).and_raise(EpubConversionService::CalibreNotInstalledError)

    post conversions_path, params: { file: file }

    expect(response).to redirect_to(conversions_path)
    expect(flash[:alert]).to eq("Calibre/ebook-convert nao encontrado.")
  end

  it "bloqueia exclusao para usuario nao logado" do
    conversion = create_conversion_for(user)

    delete conversion_path(conversion)

    expect(response).to redirect_to(login_path)
    expect(Conversion.exists?(conversion.id)).to be(true)
  end

  it "permite apagar conversao do usuario logado" do
    conversion = create_conversion_for(user)
    post login_path, params: { session: { email: user.email, password: "senha123" } }

    expect {
      delete conversion_path(conversion)
    }.to change(Conversion, :count).by(-1)

    expect(response).to redirect_to(conversions_path)
    expect(flash[:notice]).to eq("Conversao apagada com sucesso.")
  end

  it "bloqueia exclusao de conversao de outro usuario" do
    conversion = create_conversion_for(user)
    other_user = User.create!(email: "other@example.com", password: "senha123")
    post login_path, params: { session: { email: other_user.email, password: "senha123" } }

    expect {
      delete conversion_path(conversion)
    }.not_to change(Conversion, :count)

    expect(response).to have_http_status(:not_found)
  end

  def create_conversion_for(owner)
    Conversion.new(user: owner, original_filename: "exemplo.pdf").tap do |record|
      record.input_file.attach(
        io: File.open(Rails.root.join("spec/fixtures/files/exemplo.pdf")),
        filename: "exemplo.pdf",
        content_type: "application/pdf"
      )
      record.save!
    end
  end
end
