Rails.application.routes.draw do
  root "movies#index"
  # get "movies" => "movies#index"
  # get "movies/:id" => "movies#show", as: "movie"
  # get "movies/:id/edit" => "movies#edit", as: "edit_movie"
  # patch "movies/:id" => "movies#update", as: "update_movie"

  get "movies/filters/:filter" => "movies#index", as: :filtered_movies

  resources :genres

  resources :movies do
    resources :reviews
    resources :favorites, only: [ :create, :destroy ]
  end

  resource :session, only: [ :new, :create, :destroy ]
  get "signing", to: "sessions#new"
  resources :users
  get "signup" => "users#new"
end
