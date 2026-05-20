class AuthService
  AUTH_API_URL = ENV.fetch("AUTH_SERVICE_URL") { "http://localhost:3000" }

  # Calls auth-api to validate the JWT token.
  # Returns { user_id, email } if valid, raises if not.
  def self.validate_token(token)
    response = Faraday.get("#{AUTH_API_URL}/validate") do |req|
      req.headers["Authorization"] = "Bearer #{token}"
    end

    body = JSON.parse(response.body)

    unless response.status == 200 && body["valid"]
      raise "Unauthorized: #{body['error'] || 'Invalid token'}"
    end

    { user_id: body["user_id"], email: body["email"] }
  rescue Faraday::ConnectionFailed
    raise "Auth service is unavailable"
  end
end
