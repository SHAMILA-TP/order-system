class JwtService
  SECRET = ENV.fetch("JWT_SECRET") { "dev_secret_change_in_production" }
  EXPIRY = 24 * 60 * 60  # 24 hours in seconds

  def self.encode(payload)
    payload[:exp] = Time.now.to_i + EXPIRY
    JWT.encode(payload, SECRET, "HS256")
  end

  def self.decode(token)
    decoded = JWT.decode(token, SECRET, true, algorithm: "HS256")
    HashWithIndifferentAccess.new(decoded[0])
  rescue JWT::ExpiredSignature
    raise "Token has expired"
  rescue JWT::DecodeError
    raise "Invalid token"
  end
end
