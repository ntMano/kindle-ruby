require 'rails_helper'

RSpec.describe User, type: :model do
  it "cria usuario com e-mail e senha segura" do
    user = described_class.create!(email: "USER@EXAMPLE.COM ", password: "senha123")

    expect(user.email).to eq("user@example.com")
    expect(user.authenticate("senha123")).to eq(user)
  end

  it "exige e-mail unico" do
    described_class.create!(email: "user@example.com", password: "senha123")
    duplicate = described_class.new(email: "USER@example.com", password: "senha123")

    expect(duplicate).not_to be_valid
  end
end
