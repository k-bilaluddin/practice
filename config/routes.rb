Rails.application.routes.draw do
  scope :weather do
    post :temperature, to: 'weather#temperature'
    post :wind, to: 'weahter#wind'
    post :clouds, to: 'weather#clouds'
  end
end
