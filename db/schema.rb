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

ActiveRecord::Schema[8.0].define(version: 6) do
  create_table "inventory_movements", charset: "utf8mb3", force: :cascade do |t|
    t.bigint "product_id", null: false
    t.bigint "warehouse_id", null: false
    t.string "movement_type", null: false
    t.integer "quantity", null: false
    t.string "reason"
    t.bigint "performed_by_user_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_inventory_movements_on_created_at"
    t.index ["performed_by_user_id"], name: "index_inventory_movements_on_performed_by_user_id"
    t.index ["product_id"], name: "index_inventory_movements_on_product_id"
    t.index ["warehouse_id"], name: "index_inventory_movements_on_warehouse_id"
  end

  create_table "product_stocks", charset: "utf8mb3", force: :cascade do |t|
    t.bigint "product_id", null: false
    t.bigint "warehouse_id", null: false
    t.integer "quantity", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["product_id", "warehouse_id"], name: "index_product_stocks_on_product_id_and_warehouse_id", unique: true
    t.index ["product_id"], name: "index_product_stocks_on_product_id"
    t.index ["warehouse_id"], name: "index_product_stocks_on_warehouse_id"
  end

  create_table "products", charset: "utf8mb3", force: :cascade do |t|
    t.string "sku"
    t.string "name", null: false
    t.text "description"
    t.decimal "cost", precision: 12, scale: 2
    t.decimal "price", precision: 12, scale: 2
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["sku"], name: "index_products_on_sku", unique: true
  end

  create_table "roles", charset: "utf8mb3", force: :cascade do |t|
    t.string "name", null: false
    t.string "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_roles_on_name", unique: true
  end

  create_table "users", charset: "utf8mb3", force: :cascade do |t|
    t.string "email", null: false
    t.string "password_digest", null: false
    t.string "name"
    t.bigint "role_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["role_id"], name: "index_users_on_role_id"
  end

  create_table "warehouses", charset: "utf8mb3", force: :cascade do |t|
    t.string "name", null: false
    t.string "location"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "inventory_movements", "products"
  add_foreign_key "inventory_movements", "users", column: "performed_by_user_id"
  add_foreign_key "inventory_movements", "warehouses"
  add_foreign_key "product_stocks", "products"
  add_foreign_key "product_stocks", "warehouses"
  add_foreign_key "users", "roles"
end
