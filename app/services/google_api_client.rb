class GoogleApiClient
  def initialize
    @api_key = ENV["GEMINI_API_KEY"]

    if @api_key.nil?
      raise "GEMINI_API_KEY environment variable is not set."
    end
  end

  def base_url
    "https://generativelanguage.googleapis.com/v1beta/models/"
  end

  def tts
    model = "gemini-2.5-flash-preview-tts:generateContent"
    client = build_client(model)
    client
  end

  def text_gen
    model = "gemini-2.5-flash:generateContent"
    client = build_client(model)
    client
  end

  def build_client(model)
    Faraday.new(
      url: "#{base_url}#{model}",
      headers: {
        "Content-Type": "application/json",
        "X-goog-api-key": @api_key
      },
    ) do |f|
      f.response :json
    end
  end
end
