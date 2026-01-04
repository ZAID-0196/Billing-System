class CreateShopDenominations < ActiveRecord::Migration[8.1]
  def change
    create_table :shop_denominations do |t|
      t.integer :value, null: false
      t.integer :count, default: 0

      t.timestamps
    end

    add_index :shop_denominations, :value, unique: true
  end
end
