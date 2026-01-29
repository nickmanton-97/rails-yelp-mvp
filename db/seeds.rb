# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Cleaning database..."
Review.destroy_all
Restaurant.destroy_all
puts "Creating restaurants..."

restaurants = [
  {
    name: "Epicure",
    address: "75008 Paris",
    phone_number: "+33 1 53 43 43 40",
    category: "french"
  },
  {
    name: "Sushi Zen",
    address: "Tokyo, Japan",
    phone_number: "+81 3 1234 5678",
    category: "japanese"
  },
  {
    name: "Luigi’s",
    address: "Rome, Italy",
    phone_number: "+39 06 6988 1234",
    category: "italian"
  },
  {
    name: "Golden Dragon",
    address: "Beijing, China",
    phone_number: "+86 10 8888 9999",
    category: "chinese"
  },
  {
    name: "Chez Léon",
    address: "Brussels, Belgium",
    phone_number: "+32 2 511 14 15",
    category: "belgian"
  }
]

restaurants.each do |attrs|
  Restaurant.create!(attrs)
end

puts "Finished!"
