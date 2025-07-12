require "test_helper"
require "minitest/autorun"
require "ostruct"

class SpeechGeneratorTest < ActiveJob::TestCase
  test "should call client to generate text speech" do
    mock_response = OpenStruct.new(
      body: {
        "candidates" => [
          {
            "content" => {
              "parts" => [{ "inlineData" => { "data" => "Mocked summary test" } }],
            },
          },
        ],
      },
    )

    mock_client = Minitest::Mock.new
    mock_client.expect(:post, mock_response)

    mock_gapi_client = Minitest::Mock.new
    mock_gapi_client.expect(:tts, mock_client)

    speech_generator = SpeechGenerator.new(mock_gapi_client)
    result = speech_generator.call("test")

    assert_equal result, "Mocked summary test"
    assert mock_client.verify
    assert mock_gapi_client.verify
  end
end
