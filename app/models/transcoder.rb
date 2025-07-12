require "ffmpeg"

class Transcoder
  TEMP_MEDIA_PATH = "tmp/media"

  def transcode(data:, out:)
    command = [
      "-loglevel", "quiet",
      "-f", "s16le",
      "-ar", "24000",
      "-ac", "1",
      "-i", bin_to_pcm(data),
      out,
    ]

    begin
      FFMPEG.ffmpeg_capture3(*command)
    rescue => e
      puts "Error: #{e.message}"
    end
  end

  private

  def bin_to_pcm(data)
    if not Dir.exist? TEMP_MEDIA_PATH
      Dir.mkdir TEMP_MEDIA_PATH
    end

    b64 = Base64.decode64(data)
    tmp_pcm = "#{TEMP_MEDIA_PATH}/media_#{Time.now.to_i}.pcm"

    File.open(tmp_pcm, "wb") do |file|
      file.write(b64)
    end

    tmp_pcm
  end
end
