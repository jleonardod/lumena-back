class ApplicationController < ActionController::API
  include Pundit

  before_action :authenticate_request

  attr_reader :current_user

  private

  def authenticate_request
    header = request.headers['Authorization']
    header = header.split(' ').last if header
    return render json: { error: 'Missing token' }, status: :unauthorized unless header

    decoded = JsonWebToken.decode(header)
    return render json: { error: 'Invalid token' }, status: :unauthorized unless decoded

    @current_user = User.find_by(id: decoded[:sub])
    render json: { error: 'User not found' }, status: :unauthorized unless @current_user
  end
end
