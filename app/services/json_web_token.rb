# app/services/json_web_token.rb
class JsonWebToken
  def self.encode(payload, exp = 1.hour.from_now)
    payload[:exp] = exp.to_i
    JWT.encode(payload, ENV['JWT_SECRET'])
  end

  def self.decode(token)
    body = JWT.decode(token, ENV['JWT_SECRET'])[0]
    HashWithIndifferentAccess.new body
  rescue JWT::DecodeError => e
    nil
  end
end
