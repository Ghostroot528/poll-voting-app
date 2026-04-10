# config/routes.rb
Rails.application.routes.draw do
  root "polls#index"
  resources :polls do
    post 'vote', on: :member
  end
end