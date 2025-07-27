require 'faker'

puts "Seeding data..."

City.destroy_all
WeatherReport.destroy_all
User.destroy_all
Bookmark.destroy_all

# Step 1: Create some sample cities (your original 5)
city_names = [
  { name: "Winnipeg", country: "CA", lat: 49.8951, lon: -97.1384 },
  { name: "Toronto", country: "CA", lat: 43.6532, lon: -79.3832 },
  { name: "London", country: "GB", lat: 51.5074, lon: -0.1278 },
  { name: "New York", country: "US", lat: 40.7128, lon: -74.0060 },
  { name: "Tokyo", country: "JP", lat: 35.6762, lon: 139.6503 }
]

city_names.each do |city_info|
  city = City.create!(
    name: city_info[:name],
    country: city_info[:country],
    latitude: city_info[:lat],
    longitude: city_info[:lon]
  )
  
  # Fake weather data for original cities
  city.weather_reports.create!(
    reported_at: Time.now,
    temperature: rand(-30..40),
    humidity: rand(0..100),
    wind_speed: rand(0..20),
    weather_main: ["Clear", "Clouds", "Rain", "Snow", "Thunderstorm"].sample,
    weather_description: ["clear sky", "few clouds", "light rain", "snow showers", "thunderstorm"].sample
  )

  puts "Fake weather added for #{city.name}"
end

# Step 2: Add 50+ more fake cities
50.times do
  City.create!(
    name: Faker::Address.city,
    country: Faker::Address.country_code,
    latitude: Faker::Address.latitude,
    longitude: Faker::Address.longitude
  )
end

# Step 3: Add weather reports for all cities (including fakes)
City.all.each do |city|
  # Skip weather reports for original cities since they already have one
  next if city.weather_reports.any?

  city.weather_reports.create!(
    reported_at: Time.now,
    temperature: rand(-30..40),
    humidity: rand(0..100),
    wind_speed: rand(0..20),
    weather_main: ["Clear", "Clouds", "Rain", "Snow", "Thunderstorm"].sample,
    weather_description: ["clear sky", "few clouds", "light rain", "snow showers", "thunderstorm"].sample
  )
end

# Step 4: Add 100 fake users
100.times do
  User.create!(
    name: Faker::Name.name,
    email: Faker::Internet.unique.email
  )
end

# Step 5: Add bookmarks (each user bookmarks 1 to 5 random cities)
User.all.each do |user|
  City.all.sample(rand(1..5)).each do |city|
    Bookmark.find_or_create_by(user: user, city: city)
  end
end

puts "Seeding done!"
