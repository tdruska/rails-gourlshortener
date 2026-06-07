Rails.application.routes.draw do
  root "links#index"

  mount MissionControl::Jobs::Engine, at: "/jobs"

  resource :links
end
