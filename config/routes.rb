Rails.application.routes.draw do
  get "home/index"
  root "home#index"

  # Users signup
  resources :users, only: [:new, :create]

  # Sessions (login/logout)
  resources :sessions, only: [:new, :create, :destroy]
  delete "/logout", to: "sessions#destroy", as: :logout

  # Practitioner profiles & availability
  resources :practitioners do
    resources :time_slots, only: [:index, :new, :create, :edit, :update, :destroy]
    resources :appointments, only: [:create,:new, :index, :show, :edit, :update, :destroy]
    member do
      get :filter_slots   # 👈 for AJAX slot updates
    end
  end

  # Booking resources
  resources :patients, only: [:show]   # no new/edit since handled via signup
  resources :appointments, only: [:index, :show, :destroy]
end
