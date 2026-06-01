Rails.application.routes.draw do

  root 'gossips#index'

  get  '/login',  to: 'sessions#new',     as: 'login'
  post '/login',  to: 'sessions#create'
  delete '/logout', to: 'sessions#destroy', as: 'logout'

  get '/team',    to: 'static_pages#team'
  get '/contact', to: 'static_pages#contact'

  get '/welcome/:first_name',
      to: 'static_pages#welcome',
      as: 'welcome'

  resources :users, only: [:show, :new, :create]

  resources :gossips do
    resources :comments, only: [:create, :edit, :update, :destroy]
    resources :likes,    only: [:create, :destroy]
  end

end
