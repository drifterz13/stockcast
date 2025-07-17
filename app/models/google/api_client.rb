module Google
  class ApiClient
    API_BASE_URL = "https://generativelanguage.googleapis.com/v1beta/models"

    def initialize(api_key: ENV["GEMINI_API_KEY"])
      @api_key = api_key
      validate_api_key!
    end

    def text_generator
      @text_generator ||= TextGenerator.new(self)
    end

    def speech_generator
      @speech_generator ||= SpeechGenerator.new(self)
    end

    def http_client_for(model_name)
      @clients ||= {}
      @clients[model_name] ||= build_http_client(model_name)
    end

    private

    def validate_api_key!
      raise "GEMINI_API_KEY environment variable is not set." if @api_key.nil?
    end

    def build_http_client(model_name)
      Faraday.new(
        url: "#{API_BASE_URL}/#{model_name}",
        headers: {
          "Content-Type": "application/json",
          "X-goog-api-key": @api_key
        },
      ) do |f|
        f.request :json
        f.response :json
      end
    end
  end
end
