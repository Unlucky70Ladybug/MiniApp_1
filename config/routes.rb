Rails.application.routes.draw do
  root 'home_pages#top'

  get    'login',  to: 'user_sessions#new'
  post   'login',  to: 'user_sessions#create'
  delete 'logout', to: 'user_sessions#destroy'

  resources :users, only: [:new, :create]

  resources :books, only: [:new, :index, :create, :show] do
    resources :comments, only: [:create, :edit, :destroy], shallow: true
  end
end
