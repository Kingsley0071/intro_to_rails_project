class WeatherReport < ApplicationRecord
  belongs_to :city
  # Model validations
  validates :reported_at, presence: true
  validates :temperature, presence: true
  validates :humidity, presence: true
  validates :wind_speed, presence: true
  validates :weather_main, presence: true
  validates :weather_description, presence: true
end
