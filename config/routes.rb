Rails.application.routes.draw do
  root "home#index"

  resources :users
  resources :zones
  resources :centers
  resources :technologies
  resources :points
  resources :roles

  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy"
  get "home/index"
end