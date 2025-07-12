require "test_helper"
require "minitest/autorun"

class CastPipelineTest < ActiveJob::TestCase
  def setup
    @cast = Cast.create!(
      name: "my_cast",
      prompt: "my_prompt",
    )

    @transcode_file_path = "tmp/media/#{@cast.id}_cast_#{@cast.name}.wav"
    Transcoder.new.transcode(
      data: File.binread("test/fixtures/files/audio.b64"),
      out: @transcode_file_path,
    )
  end

  def teardown
    File.open(@transcode_file_path, "r") do |file|
      file.close()
      File.delete(file)
    end
  end

  test "should execute pipeline correctly" do
    mock_generated_text = "generated text"

    mock_text_generator = Minitest::Mock.new
    mock_text_generator.expect(:generate, mock_generated_text, [@cast.prompt])

    mock_speech_generator = Minitest::Mock.new
    mock_speech_generator.expect(:generate, "random_binary", [mock_generated_text])

    mock_transcoder = Minitest::Mock.new
    mock_transcoder.expect(:transcode, nil, data: "random_binary", out: @transcode_file_path)

    pipeline = CastPipeline.new(
      text_generator: mock_text_generator,
      speech_generator: mock_speech_generator,
      transcoder: mock_transcoder,
    )
    result = pipeline.process(@cast)

    assert_equal result, true
    assert mock_text_generator.verify
    assert mock_speech_generator.verify
    assert mock_transcoder.verify
  end
end
