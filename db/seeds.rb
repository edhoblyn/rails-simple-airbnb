# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

require "faker"

puts "Cleaning database..."
Flat.destroy_all

puts "Creating flats..."

10.times do
  Flat.create!(
    name: "#{Faker::Company.name} Flat",
    address: Faker::Address.full_address,
    description: Faker::Lorem.paragraph(sentence_count: 4),
    price_per_night: rand(40..250),
    number_of_guests: rand(1..8)
  )
end

puts "Done! Created #{Flat.count} flats."
