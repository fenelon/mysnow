class WeatherSnapshot < ApplicationRecord
  belongs_to :resort

  scope :latest, -> { order(fetched_at: :desc) }
  scope :fresh, -> { where(fetched_at: 6.hours.ago..) }

  def snow_depth_cm
    snow_depth
  end

  def powder_alert?
    snowfall_3day.present? && snowfall_3day >= 20
  end
end
