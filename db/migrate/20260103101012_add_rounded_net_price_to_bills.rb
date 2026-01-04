class AddRoundedNetPriceToBills < ActiveRecord::Migration[8.1]
  def change
    add_column :bills, :rounded_net_price, :decimal
  end
end
