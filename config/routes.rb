Rails.application.routes.draw do
  get 'transcriptions/new'
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Page with Start/Stop buttons + live transcription UI
  get "/transcribe", to: "transcriptions#new"

  # API endpoint: save transcription + get summary
  post "/transcriptions", to: "transcriptions#create"

  # API endpoint: fetch summary for a saved transcription
  get "/summary/:id", to: "transcriptions#summary", as: :summary

  root "transcriptions#new"
end
