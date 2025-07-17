require "test_helper"
require "minitest/autorun"
require "ostruct"

class GoogleTextGeneratorTest < ActiveJob::TestCase
  test "should call client to generate text" do
    mock_response_body = {
      "candidates" => [
        {
          "content" => {
            "parts" => [ { "text" => "Mocked text" } ]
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
    mock_gapi_client.expect(:http_client_for, mock_api_client, [ "gemini-2.5-flash:generateContent" ])

    text_generator = Google::TextGenerator.new(mock_gapi_client)
    result = text_generator.generate_from("Summary of AAPL stock during last 7 days.")

    assert_equal result, "Mocked text"
    assert mock_api_client.verify
    assert mock_gapi_client.verify
  end
end
