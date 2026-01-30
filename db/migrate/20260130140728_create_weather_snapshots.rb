class CreateWeatherSnapshots < ActiveRecord::Migration[8.1]
  def change
    create_table :weather_snapshots do |t|
      t.references :resort, null: false, foreign_key: true
      t.float :temperature
      t.float :wind_speed
      t.float :snow_depth
      t.float :snowfall_today
      t.float :snowfall_3day
      t.float :freezing_level
      t.float :temp_max_today
      t.float :temp_min_today
      t.string :avalanche_risk
      t.json :hourly_data
      t.json :daily_data
      t.datetime :fetched_at

      t.timestamps
    end

    add_index :weather_snapshots, [ :resort_id, :fetched_at ]
    add_index :weather_snapshots, :fetched_at
  end
end
