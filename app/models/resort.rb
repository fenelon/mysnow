class Resort < ApplicationRecord
  has_many :subscriptions, dependent: :destroy
  has_many :subscribers, through: :subscriptions, source: :user
  has_many :weather_snapshots, dependent: :destroy

  scope :by_country, ->(country) { where(country: country) }
  scope :search, ->(query) {
    where("name LIKE :q OR country LIKE :q", q: "%#{query}%") if query.present?
  }

  def latest_weather
    weather_snapshots.order(fetched_at: :desc).first
  end

  def vertical_drop
    return nil unless highest_point && lowest_point
    highest_point - lowest_point
  end
end
