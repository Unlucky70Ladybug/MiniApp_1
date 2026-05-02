Rails.application.routes.draw do
 root 'home_pages#top'

 resources :users, only: [:new, :create]

end
