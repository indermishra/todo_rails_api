Rails.application.routes.draw do
  resources :todos

  post '/signup', to: 'users#create'
  post '/signin', to: 'sessions#create'

  # Webpack dev server (create-react-app) may try to connect to a websocket path
  # like `/ws` from the browser when the frontend dev server is proxied to the
  # backend. If the frontend is served from a different port this can hit Rails
  # and raise RoutingError. Swallow GET /ws with a 204 No Content response to
  # avoid noisy errors while developing.
  match '/ws', to: proc { [204, {}, ['']] }, via: :get

  get "up" => "rails/health#show", as: :rails_health_check
end
