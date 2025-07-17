require "test_helper"
require "minitest/autorun"

class CastPipelineTest < ActiveJob::TestCase
  def setup
    @cast = casts(:one)

    @mock_text_generator = Minitest::Mock.new
    @mock_text_generator.expect(:generate_from, "generated text", [ @cast.prompt ])

    @mock_speech_generator = Minitest::Mock.new
    @mock_speech_generator.expect(:generate_from, "random_binary", [ "generated text" ])

    @mock_api_client = Minitest::Mock.new
    @mock_api_client.expect(:text_generator, @mock_text_generator)
    @mock_api_client.expect(:speech_generator, @mock_speech_generator)
  end

  test "should execute pipeline correctly" do
    AudioTranscodeJob.stub(:perform_later, nil) do
      CastPipeline.new(
        cast: @cast,
        api_client: @mock_api_client,
      ).process

      assert @mock_text_generator.verify
      assert @mock_speech_generator.verify
    end
  end
end
