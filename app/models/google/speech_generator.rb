module Google
  class SpeechGenerator
    MODEL_NAME = "gemini-2.5-flash-preview-tts:generateContent"

    def initialize(api_client)
      @api_client = api_client
    end

    def generate_from(text)
      response = http_client.post do |req|
        req.body = build_request_body(text)
        req.options.timeout = 360 # 6 minutes
      end

      handle_response(response)
    end

    private

    def http_client
      @api_client.http_client_for(MODEL_NAME)
    end

    def build_prompt(text)
      <<~PROMPT
        Upbeat, enthusiastic, and friendly – like a quick casual podcast chat with a knowledgeable expert tone:#{' '}
        #{text}
      PROMPT
    end

    def build_request_body(text)
      {
        "contents": [ {
          "parts": [ {
            "text": build_prompt(text)
          } ]
        } ],
        "generationConfig": {
          "responseModalities": [ "AUDIO" ],
          "speechConfig": {
            "voiceConfig": {
              "prebuiltVoiceConfig": {
                "voiceName": "Puck"
              }
            }
          }
        }
      }.to_json
    end

    def handle_response(response)
      if response.success?
        response.body.dig("candidates", 0, "content", "parts", 0, "inlineData", "data")
      else
        raise "Google API Error: #{response.status} - #{response.body}"
      end
    end
  end
end
