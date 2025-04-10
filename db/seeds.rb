# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end


puts "Seeding 50 food products..."

products_data = [
  { name: "Spaghetti Bolognese", price: 12.50 },
  { name: "Margherita Pizza", price: 10.00 },
  { name: "Classic Burger", price: 9.50 },
  { name: "Tomato Soup", price: 5.00 },
  { name: "Caesar Salad", price: 7.80 },
  { name: "Grilled Chicken", price: 11.20 },
  { name: "Beef Tacos", price: 8.40 },
  { name: "Vegetable Stir Fry", price: 9.00 },
  { name: "Seafood Paella", price: 14.00 },
  { name: "Miso Ramen", price: 10.50 },
  { name: "Fish and Chips", price: 11.50 },
  { name: "Chicken Tikka Masala", price: 12.00 },
  { name: "Beef Lasagna", price: 11.00 },
  { name: "Falafel Wrap", price: 7.20 },
  { name: "Greek Salad", price: 6.80 },
  { name: "Pulled Pork Sandwich", price: 9.80 },
  { name: "Tuna Sushi Set", price: 13.00 },
  { name: "Pumpkin Soup", price: 5.50 },
  { name: "Steak with Fries", price: 15.90 },
  { name: "Quinoa Bowl", price: 8.60 },
  { name: "Lentil Curry", price: 9.30 },
  { name: "BBQ Ribs", price: 14.50 },
  { name: "Mac and Cheese", price: 7.90 },
  { name: "Veggie Burger", price: 8.70 },
  { name: "Pad Thai", price: 10.20 },
  { name: "Chicken Shawarma", price: 9.40 },
  { name: "Fried Rice", price: 6.70 },
  { name: "Cheeseburger", price: 9.20 },
  { name: "Eggplant Parmesan", price: 10.80 },
  { name: "Turkey Club Sandwich", price: 8.90 },
  { name: "Chicken Quesadilla", price: 9.10 },
  { name: "Soba Noodles", price: 8.30 },
  { name: "Veggie Pizza", price: 10.50 },
  { name: "Margarita Chicken", price: 11.40 },
  { name: "Spinach and Ricotta Ravioli", price: 10.00 },
  { name: "Chili con Carne", price: 9.60 },
  { name: "Crispy Duck", price: 13.50 },
  { name: "Gnocchi with Pesto", price: 9.80 },
  { name: "Shakshuka", price: 7.60 },
  { name: "Kebab Plate", price: 11.00 },
  { name: "Fried Calamari", price: 8.90 },
  { name: "Avocado Toast", price: 6.50 },
  { name: "Stuffed Peppers", price: 8.40 },
  { name: "Beef Stroganoff", price: 12.20 },
  { name: "Clam Chowder", price: 7.70 },
  { name: "Pancakes with Syrup", price: 6.20 },
  { name: "Chicken Noodle Soup", price: 6.80 },
  { name: "Egg Salad Sandwich", price: 5.90 },
  { name: "Meatball Sub", price: 8.10 },
  { name: "Tofu Teriyaki", price: 9.00 }
]

products = []

products_data.each do |product_data|
  filename = "#{product_data[:name].parameterize}.avif"

  product = Product.create!(
    name: product_data[:name],
    price: product_data[:price]
  )
  products << product

  if File.exist?(Rails.root.join('app', 'assets', 'images', 'seeds', filename))
    product.image.attach(
      io: File.open(Rails.root.join('app', 'assets', 'images', 'seeds', filename)),
      filename: filename
    )
    puts "✅ Image attached for #{product_data[:name]}"
  end
end

User.create!(email:"lukasz@arkency.com", password:"password", password_confirmation:"password")
User.create!(email:"maciek@arkency.com", password:"password", password_confirmation:"password")

user_ids = User.pluck(:id)

20.times do
  order = Order.create!(
    status: %w[created paid delivered preparing ready_for_pick_up out_for_delivery].sample,
    uid: SecureRandom.uuid,
    phone: Faker::PhoneNumber.cell_phone,
    email: Faker::Internet.email,
    street: Faker::Address.street_address,
    city: Faker::Address.city,
    zip_code: Faker::Address.zip_code,
    country: Faker::Address.country,
    name: Faker::Name.name,
    created_at: Faker::Time.between(from: 7.day.ago, to: 1.day.ago),
    user_id: user_ids.sample
  )

  products.sample(rand(1..5)).each do |product|
    OrderItem.create!(
      order: order,
      product: product,
      quantity: rand(1..4)
    )
  end
end

puts "Seed complete! #{Product.count} products now in the database."
