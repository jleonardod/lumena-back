Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    origins 'http://localhost:5173' # cambia por el origen de React en dev
    resource '*',
      headers: :any,
      methods: %i[get post put patch delete options head],
      expose: ['Authorization']
  end
end
