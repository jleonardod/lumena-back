class CreateInventoryMovements < ActiveRecord::Migration[7.0]
  def change
    create_table :inventory_movements do |t|
      t.references :product, null: false, foreign_key: true
      t.references :warehouse, null: false, foreign_key: true
      t.string :movement_type, null: false # 'IN', 'OUT', 'ADJUST'
      t.integer :quantity, null: false
      t.string :reason
      t.references :performed_by_user, foreign_key: { to_table: :users }
      t.timestamps
    end
    add_index :inventory_movements, :created_at
  end
end
