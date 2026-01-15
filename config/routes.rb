Rails.application.routes.draw do
  root "pages#home"
  get "about", to: "pages#about"
  get "details", to: "pages#details"

  resources :artists, only: [:index, :show] do
    scope module: :artists do
      get "frag/newest_albums", to: "fragments#newest_albums"
      get "frag/oldest_albums", to: "fragments#oldest_albums"
      get "frag/longest_albums", to: "fragments#longest_albums"
      get "frag/named_albums", to: "fragments#named_albums"
    end
  end
  resources :albums, only: [:index, :show]

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", :as => :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
