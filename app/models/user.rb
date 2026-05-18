class User < ApplicationRecord
  has_secure_password

  has_many :conversions, dependent: :destroy

  normalizes :email, with: ->(email) { email.to_s.downcase.strip }

  validates :email, presence: true, uniqueness: { case_sensitive: false }
  validates :password, length: { minimum: 8 }, if: -> { password.present? }
end
