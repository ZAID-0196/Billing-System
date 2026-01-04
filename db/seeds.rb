# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Seed Products
products_data = [
  { name: "Product A", product_code: "P001", available_stock: 100, unit_price: 100.00, tax_percentage: 10.0 },
  { name: "Product B", product_code: "P002", available_stock: 50, unit_price: 200.00, tax_percentage: 15.0 },
  { name: "Product C", product_code: "P003", available_stock: 75, unit_price: 150.00, tax_percentage: 12.5 },
  { name: "Product D", product_code: "P004", available_stock: 30, unit_price: 300.00, tax_percentage: 18.0 },
  { name: "Product E", product_code: "P005", available_stock: 60, unit_price: 250.00, tax_percentage: 20.0 }
]

products_data.each do |product_data|
  Product.find_or_create_by!(product_code: product_data[:product_code]) do |product|
    product.name = product_data[:name]
    product.available_stock = product_data[:available_stock]
    product.unit_price = product_data[:unit_price]
    product.tax_percentage = product_data[:tax_percentage]
  end
end

# Seed Shop Denominations
denominations_data = [
  { value: 500, count: 10 },
  { value: 50, count: 20 },
  { value: 20, count: 30 },
  { value: 10, count: 40 },
  { value: 5, count: 50 },
  { value: 2, count: 100 },
  { value: 1, count: 200 }
]

denominations_data.each do |denom_data|
  ShopDenomination.find_or_create_by!(value: denom_data[:value]) do |denom|
    denom.count = denom_data[:count]
  end
end

puts "Seeded #{Product.count} products"
puts "Seeded #{ShopDenomination.count} shop denominations"
