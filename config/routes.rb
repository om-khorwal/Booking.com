Rails.application.routes.draw do
  get "home/index"

  devise_for :users, controllers: {
    registrations: 'users/registrations'
  }

  resources :services, only: [:new, :create, :show, :index, :destroy]

  # Root goes to home page (list all services)
  root to: "home#index"

  # Dashboard after login/signup
  get "dashboard", to: "dashboard#index", as: "dashboard"

  get "myservices", to: "services#myservices", as: "myservices"

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end
