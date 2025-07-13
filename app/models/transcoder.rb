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
      transcode_file_path,
    ]

    FFMPEG.ffmpeg_capture3(*command)
  end

  def tmp_path
    "tmp/media"
  end

  def wav_file_name
    "cast_#{@cast.id}.wav"
  end

  def pcm_file_name
    "cast_#{@cast.id}.pcm"
  end

  def transcode_file_path
    "#{tmp_path}/#{wav_file_name}"
  end

  def pcm_file_path
    "#{tmp_path}/#{pcm_file_name}"
  end

  private

  def create_tmp_path!
    if not Dir.exist? tmp_path
      Dir.mkdir tmp_path
    end
  end

  def convert_to_pcm(data)
    File.open(pcm_file_path, "wb") do |file|
      file.write(Base64.decode64(data))
      pcm_file_path
    end
  end
end
