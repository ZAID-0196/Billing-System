Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Root path
  root "bills#new"

  # Bills routes
  resources :bills, only: [:new, :create, :show]

  # Products routes
  resources :products

  # Customers routes (using email as identifier)
  # Use format: false to prevent .com from being interpreted as format
  get "customers/:id", to: "customers#show", as: :customer, constraints: { id: /[^\/]+/ }, format: false
  get "customers/:id/purchases", to: "customers#purchases", as: :customer_purchases, constraints: { id: /[^\/]+/ }, format: false
end
