class CreateWeatherReports < ActiveRecord::Migration[8.0]
  def change
    create_table :weather_reports do |t|
      t.references :city, null: false, foreign_key: true
      t.datetime :reported_at
      t.float :temperature
      t.integer :humidity
      t.float :wind_speed
      t.string :weather_main
      t.string :weather_description

      t.timestamps
    end
  end
end
