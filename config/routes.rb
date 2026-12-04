Rails.application.routes.draw do
  devise_for :users
  
  root "home#index"
  
  resources :products, only: [:index, :show] do
    collection do
      get :calculator # Інтегрований інженерний калькулятор витрат
    end
  end

  resources :categories, only: [:show]
  
  # Кошик та його операції (всередині draw do)
  resource :cart, only: [:show] do
    post 'add/:id', to: 'carts#add', as: 'add_to'
    patch 'update/:id', to: 'carts#update', as: 'update_item'
    delete 'remove/:id', to: 'carts#remove', as: 'remove_from'
  end

  resources :orders, only: [:new, :create, :index, :show]

  # Адмін-панель (проста авторизація ролі admin)
  namespace :admin do
    resources :products
    resources :categories
    resources :orders, only: [:index, :show, :update]
  end
end