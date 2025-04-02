require File.expand_path('../../config/environment', __FILE__)
require 'openai'
require 'open-uri'
require 'fileutils'

client = OpenAI::Client.new(access_token: ENV['OPENAI_API_KEY'])



def generate_and_save_image(client, product_name)
  begin

  prompt = "professionally looking #{product_name} made by the best chef in the world,  zoomed in centered composition,  clean lighting"

  response = client.images.generate(
    parameters: {
      prompt: prompt.strip,
      model: "dall-e-3",
      size: "1024x1024",
      quality: "standard",
      n: 1
    }
  )

    puts "Got response from API"
    puts response.inspect

    image_url = response.dig("data", 0, "url")

    unless image_url
      puts "❌ No image url"
      return nil
    end

    puts "🔍 Image URL: #{image_url}"
    filename = "#{product_name.parameterize}.png"
    filepath = Rails.root.join('app', 'assets', 'images', 'seeds', filename)

    FileUtils.mkdir_p(File.dirname(filepath))

    URI.open(image_url) do |image|
      File.open(filepath, 'wb') do |file|
        file.write(image.read)
      end
    end

    puts "✅ Generated image for: #{product_name}"
    filename
  rescue => e
    puts "❌ Error generating image for #{product_name}: #{e.message}"
    puts e.backtrace
    nil
  end
end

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

products_data.each do |product_data|
  product = Product.create!(
    name: product_data[:name],
    price: product_data[:price]
  )

  image_filename = generate_and_save_image(client, product_data[:name])
  if image_filename
    product.image.attach(
      io: File.open(Rails.root.join('app', 'assets', 'images', 'seeds', image_filename)),
      filename: image_filename
    )
  end

  sleep 3
end
