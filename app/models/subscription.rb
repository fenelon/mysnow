class Subscription < ApplicationRecord
  belongs_to :user
  belongs_to :resort

  validates :user_id, uniqueness: { scope: :resort_id }
end
