Rails.application.routes.draw do
  devise_for :users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # PWA
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Root path
  root "pages#show", slug: "home"

  # Checkout
  post "checkout/create", to: "checkout#create", as: "checkout_create"
  get "checkout/success", to: "checkout#success", as: "checkout_success"
  get "checkout/cancel", to: "checkout#cancel", as: "checkout_cancel"

  # Dynamic pages (must be last)
  get "/:slug", to: "pages#show", as: :page
end
