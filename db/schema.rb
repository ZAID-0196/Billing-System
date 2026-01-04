# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_01_03_101012) do
  create_table "bill_items", force: :cascade do |t|
    t.integer "bill_id", null: false
    t.datetime "created_at", null: false
    t.integer "product_id", null: false
    t.integer "quantity"
    t.decimal "tax_amount"
    t.decimal "total_price"
    t.decimal "unit_price"
    t.datetime "updated_at", null: false
    t.index ["bill_id"], name: "index_bill_items_on_bill_id"
    t.index ["product_id"], name: "index_bill_items_on_product_id"
  end

  create_table "bills", force: :cascade do |t|
    t.decimal "balance_amount"
    t.datetime "created_at", null: false
    t.integer "customer_id", null: false
    t.decimal "paid_amount"
    t.decimal "rounded_net_price"
    t.decimal "total_amount"
    t.decimal "total_tax"
    t.decimal "total_without_tax"
    t.datetime "updated_at", null: false
    t.index ["customer_id"], name: "index_bills_on_customer_id"
  end

  create_table "customers", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email"
    t.datetime "updated_at", null: false
  end

  create_table "denominations", force: :cascade do |t|
    t.integer "bill_id", null: false
    t.integer "count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "value"
    t.index ["bill_id"], name: "index_denominations_on_bill_id"
  end

  create_table "products", force: :cascade do |t|
    t.integer "available_stock"
    t.datetime "created_at", null: false
    t.string "name"
    t.string "product_code"
    t.decimal "tax_percentage"
    t.decimal "unit_price"
    t.datetime "updated_at", null: false
  end

  create_table "shop_denominations", force: :cascade do |t|
    t.integer "count", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "value", null: false
    t.index ["value"], name: "index_shop_denominations_on_value", unique: true
  end

  add_foreign_key "bill_items", "bills"
  add_foreign_key "bill_items", "products"
  add_foreign_key "bills", "customers"
  add_foreign_key "denominations", "bills"
end
