class UsersController < ApplicationController
  before_action :set_user, only: [:show, :update, :destroy]
  # solo admin puede listar/crear/eliminar usuarios (ver policy más abajo)
  def index
    authorize User
    users = User.all
    render json: users.as_json(only: [:id, :email, :name]).map { |u| u }
  end

  def show
    authorize @user
    render json: @user.as_json(only: [:id, :email, :name]).merge(role: @user.role&.name)
  end

  def create
    authorize User
    user = User.new(user_params)
    if user.save
      render json: user.as_json(only: [:id, :email, :name]).merge(role: user.role&.name), status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    authorize @user
    if @user.update(user_params)
      render json: @user.as_json(only: [:id, :email, :name]).merge(role: @user.role&.name)
    else
      render json: { errors: @user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @user
    @user.destroy
    head :no_content
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.permit(:email, :name, :password, :password_confirmation, :role_id)
  end
end
