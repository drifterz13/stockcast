require "test_helper"

class TranscoderTest < ActiveJob::TestCase
  def teardown
    File.open("tmp/test.wav", "r") do |file|
      file.close()
      File.delete(file)
    end
  end

  test "should transcode base64 to .wav audio file" do
    b64_file = File.open("test/fixtures/files/audio.b64")
    out = "tmp/test.wav"

    transcoder = Transcoder.new
    transcoder.transcode(data: b64_file.read, out:)

    assert File.exist?(out), true
  end
end
