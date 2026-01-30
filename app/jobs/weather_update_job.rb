class WeatherUpdateJob < ApplicationJob
  queue_as :default

  def perform
    Resort.find_each do |resort|
      WeatherService.new(resort).fetch
      sleep 0.5 # Rate limiting for Open-Meteo API
    rescue StandardError => e
      Rails.logger.error("Weather update failed for #{resort.name}: #{e.message}")
    end
  end
end
