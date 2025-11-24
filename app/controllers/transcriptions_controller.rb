class TranscriptionsController < ApplicationController

  def new
    # renders app/views/transcriptions/new.html.erb
  end

  def create
    text = params[:text].to_s.strip

    if text.blank?
      return render json: { error: "Text is required" }, status: :unprocessable_entity
    end

    transcription = Transcription.new(text: text)
    transcription.summary = SummarizationService.call(text)

    if transcription.save
      render json: {
        id: transcription.id,
        text: transcription.text,
        summary: transcription.summary
      }, status: :created
    else
      render json: { errors: transcription.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def summary
    transcription = Transcription.find(params[:id])

    render json: {
      id: transcription.id,
      summary: transcription.summary
    }
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Not found" }, status: :not_found
  end
end
