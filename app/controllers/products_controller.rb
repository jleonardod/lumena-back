class ProductsController < ApplicationController
  before_action :set_product, only: [:show, :update, :destroy]

  def index
    authorize Product
    products = Product.page(params[:page]).per(params[:per_page] || 20)
    render json: { data: products.as_json(only: [:id, :sku, :name, :price, :cost]) , meta: { total: products.total_count } }
  end

  def show
    authorize @product
    render json: @product
  end

  def create
    authorize Product
    product = Product.new(product_params)
    if product.save
      render json: product, status: :created
    else
      render json: { errors: product.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    authorize @product
    if @product.update(product_params)
      render json: @product
    else
      render json: { errors: @product.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @product
    @product.destroy
    head :no_content
  end

  private

  def set_product
    @product = Product.find(params[:id])
  end

  def product_params
    params.permit(:sku, :name, :description, :cost, :price)
  end
end
