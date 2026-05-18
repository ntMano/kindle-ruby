require "rails_helper"

RSpec.describe "Autenticacao", type: :request do
  let!(:user) { User.create!(email: "user@example.com", password: "senha123") }

  it "permite login com credenciais validas" do
    post login_path, params: { session: { email: "user@example.com", password: "senha123" } }

    expect(response).to redirect_to(conversions_path)
  end

  it "rejeita login com credenciais invalidas" do
    post login_path, params: { session: { email: "user@example.com", password: "errada" } }

    expect(response).to have_http_status(:unprocessable_content)
    expect(response.body).to include("E-mail ou senha invalidos.")
  end

  it "encerra a sessao" do
    post login_path, params: { session: { email: "user@example.com", password: "senha123" } }
    delete logout_path

    expect(response).to redirect_to(login_path)
  end
end
