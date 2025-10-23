class CreateProductStocks < ActiveRecord::Migration[7.0]
  def change
    create_table :product_stocks do |t|
      t.references :product, null: false, foreign_key: true
      t.references :warehouse, null: false, foreign_key: true
      t.integer :quantity, default: 0, null: false
      t.timestamps
    end
    add_index :product_stocks, [:product_id, :warehouse_id], unique: true
  end
end
