class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.string :name
      t.string :product_code
      t.integer :available_stock
      t.decimal :unit_price
      t.decimal :tax_percentage

      t.timestamps
    end
  end
end
