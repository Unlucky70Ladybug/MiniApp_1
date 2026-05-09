Rails.application.routes.draw do
  root 'home_pages#top'

  get    'login',  to: 'user_sessions#new'
  post   'login',  to: 'user_sessions#create'
  delete 'logout', to: 'user_sessions#destroy'

  resources :users, only: [:new, :create] do
  end

  resources :books, only: [:new, :index, :create, :show] do
    resources :comments, only: [:create, :edit, :update, :destroy]

    resources :favorites, only: [:index, :create, :destroy], shallow: true
    collection do
      get :my_favorite, to: 'favorites#favorites'
    end

    resources :interests, only: [:index, :create, :destroy], shallow: true
    collection do
      get :my_interest, to: 'interests#interests'
    end
  end
end
