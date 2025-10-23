class Product < ApplicationRecord
  has_many :product_stocks, dependent: :destroy
  has_many :warehouses, through: :product_stocks
  has_many :inventory_movements, dependent: :destroy

  validates :name, presence: true
  validates :sku, uniqueness: true, allow_nil: true
end
