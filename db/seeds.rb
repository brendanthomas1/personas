# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

10.times do
  Movie.find_or_create_by(title: Faker::Movie.title)
end

User.create! email: 'buyer@aol.com', password: 'password', persona: :buyer
User.create! email: 'seller@aol.com', password: 'password', persona: :seller
User.create! email: 'admin@aol.com', password: 'password', persona: :admin
