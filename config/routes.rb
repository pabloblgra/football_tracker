Rails.application.routes.draw do
  root "dashboard#index"

  get "signup", to: "registrations#new"
  post "signup", to: "registrations#create"

  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  resources :favorite_teams, only: [:create, :destroy]
  get "search_teams", to: "dashboard#search"
  get "fixture/:id", to: "dashboard#fixture_details", as: :fixture_details
end
