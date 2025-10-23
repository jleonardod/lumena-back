class AuthController < ApplicationController
  skip_before_action :authenticate_request, only: [:login, :signup]

  # POST /auth/signup
  def signup
    user = User.new(signup_params)
    # asigna role por defecto si no viene (staff)
    user.role = Role.find_by(name: 'staff') unless user.role
    if user.save
      render json: { user: user_response(user) }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # POST /auth/login
  def login
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      token = JsonWebToken.encode(sub: user.id, role: user.role&.name)
      render json: { access_token: token, token_type: 'Bearer', expires_in: 1.hour.to_i, user: user_response(user) }, status: :ok
    else
      render json: { error: 'Invalid email or password' }, status: :unauthorized
    end
  end

  private

  def signup_params
    params.permit(:email, :password, :password_confirmation, :name, :role_id)
  end

  def user_response(user)
    {
      id: user.id,
      email: user.email,
      name: user.name,
      role: user.role&.name
    }
  end
end
