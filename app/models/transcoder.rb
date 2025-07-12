require "ffmpeg"

class Transcoder
  def initialize(data:, out:)
    @data = data
    @out = out
  end

  def transcode
    command = [
      '-loglevel', 'quiet',
      "-f", "s16le",
      "-ar", "24000",
      "-ac", "1",
      "-i", bin_to_pcm(@data),
      @out
    ]

    begin
      _, status = FFMPEG.ffmpeg_capture3(*command)
      puts "Transcode done with status: #{status}"
    rescue => e
      puts "Error: #{e.message}"
    end
  end

  private

  def bin_to_pcm(data)
    if not Dir.exist? "tmp/media"
      Dir.mkdir "tmp/media"
    end

    b64 = Base64.decode64(data)
    tmp_pcm = "tmp/media/media_#{Time.now.to_i}.pcm"

    File.open(tmp_pcm, "wb") do |file|
      file.write(b64)
    end

    tmp_pcm
  end
end
