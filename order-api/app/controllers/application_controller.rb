class ApplicationController < ActionController::API
  before_action :authenticate_request

  attr_reader :current_user_id, :current_user_email

  private

  def authenticate_request
    token = request.headers["Authorization"]&.split(" ")&.last

    if token.nil?
      return render json: { error: "Authorization token missing" }, status: :unauthorized
    end

    user_data = AuthService.validate_token(token)
    @current_user_id = user_data[:user_id]
    @current_user_email = user_data[:email]
  rescue => e
    render json: { error: e.message }, status: :unauthorized
  end
end
