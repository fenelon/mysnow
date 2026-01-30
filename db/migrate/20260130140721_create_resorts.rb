class CreateResorts < ActiveRecord::Migration[8.1]
  def change
    create_table :resorts do |t|
      t.string :name
      t.float :latitude
      t.float :longitude
      t.string :country
      t.string :continent
      t.decimal :price, precision: 8, scale: 2
      t.string :season
      t.integer :highest_point
      t.integer :lowest_point
      t.integer :beginner_slopes
      t.integer :intermediate_slopes
      t.integer :difficult_slopes
      t.integer :total_slopes
      t.float :longest_run
      t.integer :snow_cannons
      t.integer :surface_lifts
      t.integer :chair_lifts
      t.integer :gondola_lifts
      t.integer :total_lifts
      t.integer :lift_capacity
      t.boolean :child_friendly
      t.boolean :snowparks
      t.boolean :nightskiing
      t.boolean :summer_skiing

      t.timestamps
    end

    add_index :resorts, :country
    add_index :resorts, :continent
    add_index :resorts, [ :latitude, :longitude ]
    add_index :resorts, :name
  end
end
