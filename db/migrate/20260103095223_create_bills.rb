class CreateBills < ActiveRecord::Migration[8.1]
  def change
    create_table :bills do |t|
      t.references :customer, null: false, foreign_key: true
      t.decimal :paid_amount
      t.decimal :total_without_tax
      t.decimal :total_tax
      t.decimal :total_amount
      t.decimal :balance_amount

      t.timestamps
    end
  end
end
