require "ffmpeg"

class Transcoder
  def initialize(cast)
    @cast = cast

    create_tmp_path!
  end

  def transcode(data)
    command = [
      "-loglevel", "quiet",
      "-f", "s16le",
      "-ar", "24000",
      "-ac", "1",
      "-i", convert_to_pcm(data),
      transcoded_file_name,
    ]

    FFMPEG.ffmpeg_capture3(*command)
  end

  def tmp_path
    "tmp/media"
  end

  def transcoded_file_name
    "#{tmp_path}/cast_#{@cast.id}.wav"
  end

  def pcm_file_name
    "#{tmp_path}/media_#{Time.now.to_i}.pcm"
  end

  private

  def create_tmp_path!
    if not Dir.exist? tmp_path
      Dir.mkdir tmp_path
    end
  end

  def convert_to_pcm(data)
    File.open(pcm_file_name, "wb") do |file|
      file.write(Base64.decode64(data))
      pcm_file_name
    end
  end
end
