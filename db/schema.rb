# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_01_30_140728) do
  create_table "resorts", force: :cascade do |t|
    t.integer "beginner_slopes"
    t.integer "chair_lifts"
    t.boolean "child_friendly"
    t.string "continent"
    t.string "country"
    t.datetime "created_at", null: false
    t.integer "difficult_slopes"
    t.integer "gondola_lifts"
    t.integer "highest_point"
    t.integer "intermediate_slopes"
    t.float "latitude"
    t.integer "lift_capacity"
    t.float "longest_run"
    t.float "longitude"
    t.integer "lowest_point"
    t.string "name"
    t.boolean "nightskiing"
    t.decimal "price", precision: 8, scale: 2
    t.string "season"
    t.integer "snow_cannons"
    t.boolean "snowparks"
    t.boolean "summer_skiing"
    t.integer "surface_lifts"
    t.integer "total_lifts"
    t.integer "total_slopes"
    t.datetime "updated_at", null: false
    t.index ["continent"], name: "index_resorts_on_continent"
    t.index ["country"], name: "index_resorts_on_country"
    t.index ["latitude", "longitude"], name: "index_resorts_on_latitude_and_longitude"
    t.index ["name"], name: "index_resorts_on_name"
  end

  create_table "sessions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "ip_address"
    t.datetime "updated_at", null: false
    t.string "user_agent"
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "subscriptions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "resort_id", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["resort_id"], name: "index_subscriptions_on_resort_id"
    t.index ["user_id", "resort_id"], name: "index_subscriptions_on_user_id_and_resort_id", unique: true
    t.index ["user_id"], name: "index_subscriptions_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email_address", null: false
    t.string "password_digest", null: false
    t.datetime "updated_at", null: false
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
  end

  create_table "weather_snapshots", force: :cascade do |t|
    t.string "avalanche_risk"
    t.datetime "created_at", null: false
    t.json "daily_data"
    t.datetime "fetched_at"
    t.float "freezing_level"
    t.json "hourly_data"
    t.integer "resort_id", null: false
    t.float "snow_depth"
    t.float "snowfall_3day"
    t.float "snowfall_today"
    t.float "temp_max_today"
    t.float "temp_min_today"
    t.float "temperature"
    t.datetime "updated_at", null: false
    t.float "wind_speed"
    t.index ["fetched_at"], name: "index_weather_snapshots_on_fetched_at"
    t.index ["resort_id", "fetched_at"], name: "index_weather_snapshots_on_resort_id_and_fetched_at"
    t.index ["resort_id"], name: "index_weather_snapshots_on_resort_id"
  end

  add_foreign_key "sessions", "users"
  add_foreign_key "subscriptions", "resorts"
  add_foreign_key "subscriptions", "users"
  add_foreign_key "weather_snapshots", "resorts"
end
