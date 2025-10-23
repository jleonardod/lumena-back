class WarehousesController < ApplicationController
  before_action :set_warehouse, only: [:show, :update, :destroy, :stocks]

  def index
    authorize Warehouse
    render json: Warehouse.all
  end

  def show
    authorize @warehouse
    render json: @warehouse
  end

  def create
    authorize Warehouse
    w = Warehouse.new(warehouse_params)
    if w.save
      render json: w, status: :created
    else
      render json: { errors: w.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    authorize @warehouse
    if @warehouse.update(warehouse_params)
      render json: @warehouse
    else
      render json: { errors: @warehouse.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @warehouse
    @warehouse.destroy
    head :no_content
  end

  # GET /warehouses/:id/stocks
  def stocks
    authorize @warehouse
    stocks = @warehouse.product_stocks.includes(:product)
    render json: stocks.map { |s| { product_id: s.product_id, product_name: s.product.name, quantity: s.quantity } }
  end

  private

  def set_warehouse
    @warehouse = Warehouse.find(params[:id])
  end

  def warehouse_params
    params.permit(:name, :location)
  end
end
