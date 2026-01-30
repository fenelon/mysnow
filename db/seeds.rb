require "csv"

csv_path = Rails.root.join("db/data/resorts.csv")

unless File.exist?(csv_path)
  puts "CSV file not found at #{csv_path}"
  exit
end

puts "Importing resorts from CSV..."

CSV.foreach(csv_path, headers: true) do |row|
  Resort.find_or_create_by!(name: row["Resort"], country: row["Country"]) do |resort|
    resort.latitude           = row["Latitude"].to_f
    resort.longitude          = row["Longitude"].to_f
    resort.continent          = row["Continent"]
    resort.price              = row["Price"].present? ? row["Price"].to_d : nil
    resort.season             = row["Season"]
    resort.highest_point      = row["Highest point"].present? ? row["Highest point"].to_i : nil
    resort.lowest_point       = row["Lowest point"].present? ? row["Lowest point"].to_i : nil
    resort.beginner_slopes    = row["Beginner slopes"].present? ? row["Beginner slopes"].to_i : nil
    resort.intermediate_slopes = row["Intermediate slopes"].present? ? row["Intermediate slopes"].to_i : nil
    resort.difficult_slopes   = row["Difficult slopes"].present? ? row["Difficult slopes"].to_i : nil
    resort.total_slopes       = row["Total slopes"].present? ? row["Total slopes"].to_i : nil
    resort.longest_run        = row["Longest run"].present? ? row["Longest run"].to_f : nil
    resort.snow_cannons       = row["Snow cannons"].present? ? row["Snow cannons"].to_i : nil
    resort.surface_lifts      = row["Surface lifts"].present? ? row["Surface lifts"].to_i : nil
    resort.chair_lifts        = row["Chair lifts"].present? ? row["Chair lifts"].to_i : nil
    resort.gondola_lifts      = row["Gondola lifts"].present? ? row["Gondola lifts"].to_i : nil
    resort.total_lifts        = row["Total lifts"].present? ? row["Total lifts"].to_i : nil
    resort.lift_capacity      = row["Lift capacity"].present? ? row["Lift capacity"].to_i : nil
    resort.child_friendly     = row["Child friendly"] == "Yes"
    resort.snowparks          = row["Snowparks"] == "Yes"
    resort.nightskiing        = row["Nightskiing"] == "Yes"
    resort.summer_skiing      = row["Summer skiing"] == "Yes"
  end
end

puts "Imported #{Resort.count} resorts."
