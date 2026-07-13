# config/routes.rb
Rails.application.routes.draw do
  devise_for :users
  
  root 'posts#index'
  
  resources :posts do
    resources :comments, only: [:create, :destroy]
    member do
      post :toggle_like
    end
  end
  
  resources :friends, only: [:index, :create, :destroy] do
    member do
      patch :accept
      delete :reject
    end
  end
  
  resources :messages, only: [:index, :show, :create]
  
  resources :chats do
    member do
      post :add_participant
      delete :remove_participant
    end
  end
  
  resources :users, only: [:index, :show]
end
