# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
airports = [ "BWE", "HTS", "ISP", "LHR", "RUH", "SCO", "XNA", "YIP", "ZQN" ]
airports.each do |airport_code|
  Airport.find_or_create_by!(airport_code: airport_code)
end

50.times do
  airports = [ "BWE", "HTS", "ISP", "LHR", "RUH", "SCO", "XNA", "YIP", "ZQN" ]
  depAp = airports.delete_at(rand(airports.length))
  arrAp = airports.delete_at(rand(airports.length))
  Flight.find_or_create_by!(
    departure_airport: Airport.find_by(airport_code: depAp),
    arrival_airport: Airport.find_by(airport_code: arrAp),
    start_datetime: rand(30.days.ago..30.days.from_now).change(usec: 0),
    flight_duration: rand(30..300)
)
end
