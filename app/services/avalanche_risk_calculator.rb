class AvalancheRiskCalculator
  # Simplified avalanche risk calculation from weather data
  # Score: snowfall (0-6) + wind (0-3) + temperature swing (0-2) = 0-11
  # 0-2: low, 3-5: moderate, 6-8: high, 9+: extreme

  def initialize(snowfall_3day:, wind_speed:, temp_max:, temp_min:)
    @snowfall_3day = snowfall_3day || 0
    @wind_speed = wind_speed || 0
    @temp_max = temp_max || 0
    @temp_min = temp_min || 0
  end

  def calculate
    score = snowfall_score + wind_score + temperature_score
    risk_level(score)
  end

  private

  def snowfall_score
    case @snowfall_3day
    when 0..5 then 0
    when 5..15 then 1
    when 15..30 then 2
    when 30..50 then 3
    when 50..80 then 4
    when 80..120 then 5
    else 6
    end
  end

  def wind_score
    case @wind_speed
    when 0..20 then 0
    when 20..40 then 1
    when 40..60 then 2
    else 3
    end
  end

  def temperature_score
    swing = (@temp_max - @temp_min).abs
    # Rapid warming (above freezing max with below-freezing min) increases risk
    if @temp_max > 2 && @temp_min < -5
      2
    elsif swing > 15
      1
    else
      0
    end
  end

  def risk_level(score)
    case score
    when 0..2 then "low"
    when 3..5 then "moderate"
    when 6..8 then "high"
    else "extreme"
    end
  end
end
