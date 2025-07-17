module Google
  class TextGenerator
    MODEL_NAME = "gemini-2.5-flash:generateContent"

    def initialize(api_client)
      @api_client = api_client
    end

    def generate_from(text)
      response = http_client.post do |req|
        req.body = build_request_body(text)
      end

      handle_response(response)
    end

    private

    def http_client
      @api_client.http_client_for(MODEL_NAME)
    end

    def system_prompt
      <<~PROMPT
        You are a skilled podcast host who transforms user questions into engaging 30 seconds audio summaries. Please exclude description that's not the content that speaker going to use.
      PROMPT
    end

    def build_request_body(text)
      {
        "system_instruction": {
          "parts": [
            {
              "text": system_prompt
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

    def handle_response(response)
      if response.success?
        response.body.dig("candidates", 0, "content", "parts", 0, "text")
      else
        raise "Google API Error: #{response.status} - #{response.body}"
      end
    end
  end
end
