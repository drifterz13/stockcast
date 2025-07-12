require "test_helper"
require "minitest/autorun"
require "ostruct"

class SpeechGeneratorTest < ActiveJob::TestCase
  test "should call client to generate text" do
    mock_response = OpenStruct.new(
      body: {
        "candidates" => [
          {
            "content" => {
              "parts" => [{ "text" => "Mocked text" }],
            },
          },
        ],
      },
    )

    mock_client = Minitest::Mock.new
    mock_client.expect(:post, mock_response)

    mock_gapi_client = Minitest::Mock.new
    mock_gapi_client.expect(:text_gen, mock_client)

    speech_generator = TextGenerator.new(mock_gapi_client)
    result = speech_generator.call("test")

    assert_equal result, "Mocked text"
    assert mock_client.verify
    assert mock_gapi_client.verify
  end
end
