require "test_helper"

class TranscoderTest < ActiveJob::TestCase
  def setup
    cast = casts(:one)

    @pcm_filename = "#{Audio::TEMP_PATH}/cast_#{cast.id}.pcm"
    @wav_filename = "#{Audio::TEMP_PATH}/cast_#{cast.id}.wav"

    Audio.create_tmp_path
    Audio.to_pcm(
      data: File.binread("test/fixtures/files/audio.b64"),
      filename: @pcm_filename
    )
  end

  def teardown
    if File.exist? @wav_filename
      File.open(@wav_filename, "r") do |file|
        file.close()
        File.delete(file)
      end
    end

    if File.exist? @pcm_filename
      File.open(@pcm_filename, "r") do |file|
        file.close()
        File.delete(file)
      end
    end
  end

  test "should transcode base64 to .wav audio file" do
    transcoder = Audio::Transcoder.new
    transcoder.transcode(
      from: @pcm_filename,
      to: @wav_filename,
    )

    assert File.exist?(@wav_filename), true
  end
end
