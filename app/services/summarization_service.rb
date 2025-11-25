class SummarizationService
  def self.call(text)
    new(text).call
  end

  def initialize(text)
    @text = text
    @client = OpenAI::Client.new(access_token: ENV["OPENAI_API_KEY"])
  end

  def call
    # If input is too short, skip LLM to save tokens
    return @text if @text.length < 50

    begin
      response = @client.chat(
        parameters: {
          model: "gpt-4o-mini",
          temperature: 0.3,
          messages: [
            {
              role: "system",
              content: "You summarize spoken conversations into 3–5 short bullet points."
            },
            {
              role: "user",
              content: @text
            }
          ]
        }
      )

      response.dig("choices", 0, "message", "content").to_s.strip
    rescue Faraday::TooManyRequestsError
      "Summary temporarily unavailable due to API rate limits."
    rescue => e
      Rails.logger.error("OpenAI Error: #{e.message}")
      "Summary could not be generated."
    end
  end
end
