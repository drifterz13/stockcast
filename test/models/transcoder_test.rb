require "test_helper"

class TranscoderTest < ActiveJob::TestCase
  def setup
    @cast = casts(:one)
    @audio_data = File.binread("test/fixtures/files/audio.b64")
    @transcoder = Transcoder.new @cast
  end

  def teardown
    if File.exist? @transcoder.transcoded_file_name
      File.open(@transcoder.transcoded_file_name, "r") do |file|
        file.close()
        File.delete(file)
      end
    end

    if File.exist? @transcoder.pcm_file_name
      File.open(@transcoder.pcm_file_name, "r") do |file|
        file.close()
        File.delete(file)
      end
    end
  end

  test "should transcode base64 to .wav audio file" do
    transcoder = Transcoder.new @cast
    transcoder.transcode(@audio_data)
    expected_transcoded_file_name = "tmp/media/cast_#{@cast.id}.wav"

    assert_equal @transcoder.transcoded_file_name, expected_transcoded_file_name
    assert File.exist?(expected_transcoded_file_name), true
  end
end
