require "rails_helper"

RSpec.describe SummarizationService do
  it "returns original text if too short" do
    text = "Short text"
    result = described_class.call(text)
    expect(result).to eq(text)
  end

  it "calls OpenAI for longer text" do
    fake_client = instance_double(OpenAI::Client)
    allow(OpenAI::Client).to receive(:new).and_return(fake_client)

    response = {
      "choices" => [
        { "message" => { "content" => "Summarized content." } }
      ]
    }.deep_stringify_keys

    expect(fake_client).to receive(:chat).and_return(response)

    long_text = "This is a sufficiently long piece of text that should be summarized."
    result = described_class.call(long_text)
    expect(result).to eq("Summarized content.")
  end
end
