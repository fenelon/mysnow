class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_many :subscriptions, dependent: :destroy
  has_many :subscribed_resorts, through: :subscriptions, source: :resort

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  generates_token_for :magic_link, expires_in: 15.minutes
end
