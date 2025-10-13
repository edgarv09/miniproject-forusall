Rails.application.routes.draw do
  resources :audit_logs
  resources :webhook_endpoints
  resources :notifications
  resources :approvals
  resources :time_off_requests
  resources :holidays
  resources :leave_balances
  resources :time_off_policies
  resources :time_off_types
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Custom health check with database and Redis status
  get "health" => "health#show", as: :health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "home#index"

  # Sidekiq Web UI (only in development, protected for admins)
  if Rails.env.development?
    require 'sidekiq/web'
    authenticate :user, ->(u) { u.respond_to?(:admin?) ? u.admin? : u.role == 'admin' } do
      mount Sidekiq::Web => '/sidekiq'
    end
  end
end
