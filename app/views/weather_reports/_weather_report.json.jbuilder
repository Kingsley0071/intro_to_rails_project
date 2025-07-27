json.extract! weather_report, :id, :city_id, :reported_at, :temperature, :humidity, :wind_speed, :weather_main, :weather_description, :created_at, :updated_at
json.url weather_report_url(weather_report, format: :json)
