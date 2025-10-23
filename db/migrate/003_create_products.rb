class CreateProducts < ActiveRecord::Migration[7.0]
  def change
    create_table :products do |t|
      t.string :sku, index: { unique: true }
      t.string :name, null: false
      t.text :description
      t.decimal :cost, precision: 12, scale: 2
      t.decimal :price, precision: 12, scale: 2
      t.timestamps
    end
  end
end
