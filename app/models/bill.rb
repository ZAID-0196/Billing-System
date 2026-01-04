class Bill < ApplicationRecord
  belongs_to :customer
  has_many :bill_items, dependent: :destroy
  has_many :denominations
end
