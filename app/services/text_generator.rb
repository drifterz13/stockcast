class TextGenerator
  def initialize(client = GoogleApiClient.new)
    @client = client.text_gen
  end

  def call(from_text)
    response = @client.post do |req|
      req.body = build_request_body(from_text)
    end

    body = response.body
    body.dig("candidates", 0, "content", "parts", 0, "text")
  end

  private

  def system_prompt
    <<~PROMPT
      You are a skilled podcast host who transforms user questions into engaging 30 seconds audio summaries.
    PROMPT
  end

  def build_request_body(text)
    {
      "system_instruction": {
        "parts": [
          {
            "text": text
          }
        ]
      },
      "contents": [
        {
          "parts": [
            {
              "text": text
            }
          ]
        }
      ]
    }.to_json
  end
end
