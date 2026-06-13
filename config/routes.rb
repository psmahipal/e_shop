Rails.application.routes.draw do
  devise_for :users
 
  get "up" => "rails/health#show", as: :rails_health_check

  #  get "home/index"
  #  root "home#index"

  resources :products
  resources :orders
  resources :customers

  root "products#index"
  
end
