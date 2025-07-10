class TextGenService
  def initialize(client = GoogleApiClient.new)
    @client = client.text_gen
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
      #{text}
    PROMPT
  end

  def build_request_body(text)
    {
      "contents": [{
        "parts": [{
          "text": text,
        }],
      }],
    }.to_json
  end
end
