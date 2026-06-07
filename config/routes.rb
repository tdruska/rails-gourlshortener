Rails.application.routes.draw do
  root "links#index"

  mount MissionControl::Jobs::Engine, at: "/jobs"

  resources :links do
    resource :views, only: [ :create ]
  end
end
