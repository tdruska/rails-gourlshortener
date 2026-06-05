Rails.application.routes.draw do
  root "urls#index"

  resource :urls
end
