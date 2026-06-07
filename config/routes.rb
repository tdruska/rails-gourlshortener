Rails.application.routes.draw do
  root "links#index"

  mount MissionControl::Jobs::Engine, at: "/jobs"

  resources :links
  get "v/:key", to: "links#view", as: "link_view"
end
