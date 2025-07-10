class SpeechGenService
  def initialize(client = GoogleApiClient.new)
    @client = client.tts
  end

  def call(from_text)
    response = @client.post do |req|
      req.body = build_request_body(
        build_prompt(from_text),
      )
    end

    response
  end

  private

  def build_prompt(text)
    <<~PROMPT
      Output: Generate audio for a 3-minute finance news podcast
      Tone: "Upbeat, enthusiastic, and friendly – like a casual chat with a knowledgeable expert."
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
              "voiceName": "Kore"
            }
          }
        }
      }
   }.to_json
  end
end
