require "rails_helper"

RSpec.describe "Transcriptions", type: :request do
  describe "POST /transcriptions" do
    it "creates a transcription and returns summary" do
      allow(SummarizationService).to receive(:call).and_return("Test summary")

      post "/transcriptions",
           params: { text: "This is a test transcription." },
           as: :json

      expect(response).to have_http_status(:created)
      json = JSON.parse(response.body)

      expect(json["text"]).to eq("This is a test transcription.")
      expect(json["summary"]).to eq("Test summary")
      expect(SummarizationService).to have_received(:call).with("This is a test transcription.")
    end

    it "returns 422 when text is blank" do
      post "/transcriptions", params: { text: "" }, as: :json
      expect(response).to have_http_status(:unprocessable_entity)
    end
  end

  describe "GET /summary/:id" do
    let!(:transcription) { Transcription.create!(text: "Hello", summary: "Short summary") }

    it "returns summary for valid id" do
      get summary_path(transcription.id)

      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json["summary"]).to eq("Short summary")
    end

    it "returns 404 for invalid id" do
      get "/summary/999_999_999"
      expect(response).to have_http_status(:not_found)
    end
  end
end
