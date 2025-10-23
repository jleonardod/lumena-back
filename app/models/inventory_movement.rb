class InventoryMovement < ApplicationRecord
  belongs_to :product
  belongs_to :warehouse
  belongs_to :performed_by_user, class_name: 'User', optional: true

  MOVEMENT_TYPES = %w[IN OUT ADJUST].freeze
  validates :movement_type, inclusion: { in: MOVEMENT_TYPES }
  validates :quantity, numericality: { greater_than: 0, only_integer: true }
end
