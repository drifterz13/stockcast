class SpeechGenerator
  def initialize(client = GoogleApiClient.new)
    @client = client.tts
  end

  def call(from_text)
    response = @client.post do |req|
      req.body = build_request_body(
        build_prompt(from_text),
      )
      req.options.timeout = 360 # 6 minutes
    end

    body = response.body
    body.dig("candidates", 0, "content", "parts", 0, "inlineData", "data")
  end

  private

  def build_prompt(text)
    <<~PROMPT
      Tone: "Upbeat, enthusiastic, and friendly – like a casual podcast chat with a knowledgeable expert."
      #{text}
    PROMPT
  end

  def build_request_body(text)
    {
      "contents": [ {
        "parts": [ {
          "text": text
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
end
