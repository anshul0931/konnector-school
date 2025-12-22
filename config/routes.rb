Rails.application.routes.draw do
  devise_for :users

  root "dashboard#index"

  namespace :admin do
    resources :schools
    resources :school_admins, only: [:new, :create, :index]
  end

  namespace :school_admin do
    resource :school, only: [:edit, :update]
    resources :courses, only: [:index, :new, :create]
    resources :batches, only: [:index, :new, :create]
    resources :enrollments, only: [:index, :update]
  end

  namespace :student do
    resources :batches, only: [:index]
    resources :enrollments, only: [:index, :create]
    get "classmates", to: "students#classmates"
  end

  namespace :api do
    namespace :v1 do
      resources :schools, only: [:index]
      resources :courses, only: [:index]
      resources :batches, only: [:index]
    end
  end
end
