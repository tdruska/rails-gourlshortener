Rails.application.routes.draw do
  root "links#index"

  mount MissionControl::Jobs::Engine, at: "/jobs"

  resources :links do
    resources :views, only: [ :index ]
  end
  get "v/:key", to: "links#view", as: "link_view"
end
