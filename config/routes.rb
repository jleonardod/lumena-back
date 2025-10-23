Rails.application.routes.draw do
  post 'auth/signup', to: 'auth#signup'
  post 'auth/login', to: 'auth#login'

  resources :users, only: [:index, :show, :create, :update, :destroy]
  resources :roles, only: [:index, :create]
  resources :products
  resources :warehouses do
    member do
      get 'stocks'
    end
  end
  resources :inventory_movements, only: [:index, :create]

  # health check
  get '/health', to: proc { [200, {}, ['OK']] }
end
