require "test_helper"
require "minitest/autorun"

class GoogleSpeechGeneratorTest < ActiveJob::TestCase
  test "should call client to generate text speech" do
    mock_response_body = {
      "candidates" => [
        {
          "content" => {
            "parts" => [ { "inlineData" => { "data" => "Mocked summary test" } } ]
          }
        }
      ]
    }

    MockResponse = Struct.new(:body) do
      def success?
        true
      end
    end

    mock_api_client = Minitest::Mock.new
    mock_api_client.expect(:post, MockResponse.new(mock_response_body))

    mock_gapi_client = Minitest::Mock.new
    mock_gapi_client.expect(:http_client_for, mock_api_client, [ "gemini-2.5-flash-preview-tts:generateContent" ])

    speech_generator = Google::SpeechGenerator.new(mock_gapi_client)
    result = speech_generator.generate_from("Podcast script for today's weather summarize")

    assert_equal result, "Mocked summary test"
    assert mock_api_client.verify
    assert mock_gapi_client.verify
  end
end
