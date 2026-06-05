Rails.application.routes.draw do
  root "links#index"

  resource :links
end
