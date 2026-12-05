class ContactMessage < ApplicationRecord
  validates :name, :email, :body, presence: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :body, length: { minimum: 10, maximum: 5000 }
end
