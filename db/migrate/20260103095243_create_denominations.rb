class CreateDenominations < ActiveRecord::Migration[8.1]
  def change
    create_table :denominations do |t|
      t.integer :value
      t.integer :count
      t.references :bill, null: false, foreign_key: true

      t.timestamps
    end
  end
end
