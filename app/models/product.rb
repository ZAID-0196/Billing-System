class Product < ApplicationRecord
  validates :product_code, presence: true, uniqueness: true
  validates :name, presence: true
  validates :available_stock, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :unit_price, presence: true, numericality: { greater_than: 0 }
  validates :tax_percentage, presence: true, numericality: { greater_than_or_equal_to: 0 }
end
