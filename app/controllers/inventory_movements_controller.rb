class InventoryMovementsController < ApplicationController
  def index
    authorize InventoryMovement
    movements = InventoryMovement.order(created_at: :desc).page(params[:page]).per(params[:per_page] || 20)
    render json: { data: movements.as_json, meta: { total: movements.total_count } }
  end

  def create
    authorize InventoryMovement
    ActiveRecord::Base.transaction do
      product = Product.find(params[:product_id])
      warehouse = Warehouse.find(params[:warehouse_id])
      qty = params[:quantity].to_i
      movement_type = params[:movement_type]

      # obtener o crear stock
      stock = ProductStock.find_or_create_by!(product: product, warehouse: warehouse)
      # calcular nuevo stock
      new_qty = case movement_type
                when 'IN'
                  stock.quantity + qty
                when 'OUT'
                  stock.quantity - qty
                when 'ADJUST'
                  qty # ajuste directo
                else
                  raise ActiveRecord::Rollback, "Invalid movement_type"
                end

      if new_qty < 0
        render json: { error: 'Insufficient stock' }, status: :unprocessable_entity
        raise ActiveRecord::Rollback
      end

      # actualizar stock
      if movement_type == 'ADJUST'
        stock.update!(quantity: new_qty)
      else
        stock.update!(quantity: new_qty)
      end

      movement = InventoryMovement.create!(
        product: product,
        warehouse: warehouse,
        movement_type: movement_type,
        quantity: qty,
        reason: params[:reason],
        performed_by_user: current_user
      )

      render json: movement, status: :created
    end
  rescue ActiveRecord::RecordInvalid => e
    render json: { errors: e.record.errors.full_messages }, status: :unprocessable_entity
  end
end
