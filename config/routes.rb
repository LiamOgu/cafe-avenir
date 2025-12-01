Rails.application.routes.draw do
  resources :menus
  resources :offre_speciales
  resources :reservations
  resources :commandes

  # admin carousel slides removed

  get "histoire", to: "pages#history", as: :history
  root "pages#home"

  get "up" => "rails/health#show", as: :rails_health_check
end
