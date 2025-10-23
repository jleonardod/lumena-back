class Warehouse < ApplicationRecord
  has_many :product_stocks, dependent: :destroy
  has_many :products, through: :product_stocks
  has_many :inventory_movements, dependent: :destroy

  validates :name, presence: true
end
