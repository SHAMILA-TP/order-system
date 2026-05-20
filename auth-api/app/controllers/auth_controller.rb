class AuthController < ApplicationController
  # POST /register
  def register
    user = User.new(user_params)

    if user.save
      token = JwtService.encode(user_id: user.id, email: user.email)
      render json: { message: "Registered successfully", token: token, user: { id: user.id, email: user.email } }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # POST /login
  def login
    user = User.find_by(email: params[:email]&.downcase)

    if user&.authenticate(params[:password])
      token = JwtService.encode(user_id: user.id, email: user.email)
      render json: { message: "Login successful", token: token, user: { id: user.id, email: user.email } }
    else
      render json: { error: "Invalid email or password" }, status: :unauthorized
    end
  end

  # GET /validate
  # Called by order-api to verify a token is valid
  def validate
    token = request.headers["Authorization"]&.split(" ")&.last

    if token.nil?
      return render json: { valid: false, error: "No token provided" }, status: :unauthorized
    end

    payload = JwtService.decode(token)
    user = User.find_by(id: payload[:user_id])

    if user
      render json: { valid: true, user_id: user.id, email: user.email }
    else
      render json: { valid: false, error: "User not found" }, status: :unauthorized
    end
  rescue => e
    render json: { valid: false, error: e.message }, status: :unauthorized
  end

  private

  def user_params
    params.permit(:email, :password, :password_confirmation)
  end
end
