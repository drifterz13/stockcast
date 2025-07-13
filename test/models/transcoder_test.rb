require "test_helper"

class TranscoderTest < ActiveJob::TestCase
  def setup
    @cast = casts(:one)
    @audio_data = File.binread("test/fixtures/files/audio.b64")
    @transcoder = Transcoder.new @cast
  end

  def teardown
    if File.exist? @transcoder.transcode_file_path
      File.open(@transcoder.transcode_file_path, "r") do |file|
        file.close()
        File.delete(file)
      end
    end

    if File.exist? @transcoder.pcm_file_path
      File.open(@transcoder.pcm_file_path, "r") do |file|
        file.close()
        File.delete(file)
      end
    end
  end

  test "should transcode base64 to .wav audio file" do
    transcoder = Transcoder.new @cast
    transcoder.transcode(@audio_data)
    expected_transcode_file_path = "tmp/media/cast_#{@cast.id}.wav"

    assert_equal @transcoder.transcode_file_path, expected_transcode_file_path
    assert File.exist?(expected_transcode_file_path), true
  end
end
