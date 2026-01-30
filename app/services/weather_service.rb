class WeatherService
  BASE_URL = "https://api.open-meteo.com/v1/forecast"

  def initialize(resort)
    @resort = resort
  end

  def fetch
    response = make_request
    return nil unless response

    data = JSON.parse(response.body)
    save_snapshot(data)
  end

  private

  def make_request
    uri = URI(BASE_URL)
    uri.query = URI.encode_www_form(
      latitude: @resort.latitude,
      longitude: @resort.longitude,
      hourly: "snowfall,snow_depth,temperature_2m,wind_speed_10m,freezing_level_height",
      daily: "snowfall_sum,temperature_2m_max,temperature_2m_min",
      forecast_days: 7,
      timezone: "auto"
    )

    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = true
    http.open_timeout = 10
    http.read_timeout = 10
    store = OpenSSL::X509::Store.new
    store.set_default_paths
    store.flags = OpenSSL::X509::V_FLAG_PARTIAL_CHAIN
    http.cert_store = store

    response = http.request(Net::HTTP::Get.new(uri))
    response.is_a?(Net::HTTPSuccess) ? response : nil
  rescue StandardError => e
    Rails.logger.error("WeatherService error for #{@resort.name}: #{e.message}")
    nil
  end

  def save_snapshot(data)
    hourly = data["hourly"] || {}
    daily = data["daily"] || {}

    current_temp = hourly["temperature_2m"]&.first
    current_wind = hourly["wind_speed_10m"]&.first
    current_snow_depth = hourly["snow_depth"]&.first
    current_freezing = hourly["freezing_level_height"]&.first

    snowfall_today = daily["snowfall_sum"]&.first || 0
    snowfall_3day = (daily["snowfall_sum"] || []).first(3).sum
    temp_max = daily["temperature_2m_max"]&.first
    temp_min = daily["temperature_2m_min"]&.first

    avalanche_risk = AvalancheRiskCalculator.new(
      snowfall_3day: snowfall_3day,
      wind_speed: current_wind,
      temp_max: temp_max,
      temp_min: temp_min
    ).calculate

    @resort.weather_snapshots.create!(
      temperature: current_temp,
      wind_speed: current_wind,
      snow_depth: current_snow_depth,
      snowfall_today: snowfall_today,
      snowfall_3day: snowfall_3day,
      freezing_level: current_freezing,
      temp_max_today: temp_max,
      temp_min_today: temp_min,
      avalanche_risk: avalanche_risk,
      hourly_data: hourly,
      daily_data: daily,
      fetched_at: Time.current
    )
  end
end
