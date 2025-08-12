require_relative "../lib/persona_routes"

Rails.application.routes.draw do
  extend PersonaRoutes

  devise_for :users

  root "home#home"
  get "up" => "rails/health#show", as: :rails_health_check

  persona_scope "buyer" do
    resources :movies
  end

  persona_scope "seller" do
    resources :movies
  end

  persona_scope "admin" do
    resources :movies
  end
end
