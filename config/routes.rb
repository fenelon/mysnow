Rails.application.routes.draw do
  root "resorts#index"

  resources :resorts, only: [ :index, :show ]
  resource :magic_link, only: [ :new, :create ]
  get "auth/:token", to: "magic_sessions#show", as: :magic_session
  resource :session, only: [ :destroy ]
  resources :subscriptions, only: [ :create, :destroy ]
  get "my_resorts", to: "my_resorts#index", as: :my_resorts

  get "up" => "rails/health#show", as: :rails_health_check
end
