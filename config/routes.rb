Rails.application.routes.draw do
  devise_for :users
  root "products#index"

  resources :products do
    member do
      get "add-to-order"
    end
  end

  get "orders/clear" => "orders#clear"

  get "orders/:uid" => "orders#show"
  post "orders/:uid" => "orders#order"
  get "my_orders" => "orders#my_orders"

  put "favourite_products" => "favourite_products#update"

  resources :orders do
    member do
      post "add-item"
      post "pay"
      post "remove-item"
    end
  end



  get "restaurant" => "restaurant#index"
  get "restaurant/show_order/:id" => "restaurant#show_order", as: :restaurant_show_order
  get "restaurant/edit_order/:id" => "restaurant#edit_order", as: :restaurant_edit_order
  patch "restaurant/adjust_order/:id" => "restaurant#adjust_order", as: :restaurant_adjust_order

  resources :restaurant do
    member do
      patch "advance_order"
    end
  end

  resources :products
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
