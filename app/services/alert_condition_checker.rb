class AlertConditionChecker
  SNOWFALL_THRESHOLD = 20 # cm over 3 days

  def initialize(resort)
    @resort = resort
    @weather = resort.latest_weather
  end

  def alert?
    return false unless @weather
    @weather.powder_alert?
  end

  def alert_data
    return nil unless alert?

    {
      resort: @resort,
      snowfall_3day: @weather.snowfall_3day,
      snow_depth: @weather.snow_depth,
      avalanche_risk: @weather.avalanche_risk,
      temperature: @weather.temperature,
      wind_speed: @weather.wind_speed
    }
  end
end
