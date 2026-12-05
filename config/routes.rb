Rails.application.routes.draw do
  devise_for :users

  root "home#index"

  resources :products, only: [:index, :show] do
    collection do
      get :calculator
    end
    resources :reviews, only: [:create]
  end

  resources :categories, only: [:show]

  resource :cart, only: [:show] do
    post "add/:id", to: "carts#add", as: "add_to"
    patch "update/:id", to: "carts#update", as: "update_item"
    delete "remove/:id", to: "carts#remove", as: "remove_from"
  end

  resources :orders, only: [:index, :show, :new, :create] do
    member do
      post :pay   # імітація оплати
    end
  end

  # Зворотний зв'язок
  get  "contact", to: "contact_messages#new", as: :contact
  post "contact", to: "contact_messages#create"

  # Адмін-панель
  namespace :admin do
    root to: "products#index"
    resources :products
    resources :categories
    resources :orders, only: [:index, :show, :update]
    resources :contact_messages, only: [:index, :update]
  end

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end
