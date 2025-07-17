require "ffmpeg"

module Audio
  class InvalidFileExtError < StandardError
  end

  class Transcoder
    def initialize
      Audio.create_tmp_path
    end

    def transcode(from:, to:)
      validate_extension(from, "pcm")
      validate_extension(to, "wav")

      command = [
        "-loglevel", "quiet",
        "-f", "s16le",
        "-ar", "24000",
        "-ac", "1",
        "-i", from,
        to
      ]

      FFMPEG.ffmpeg_capture3(*command)
    end

    private

    def validate_extension(filename, ext)
      raise InvalidFileExtError.new "Invalid file extension: #{filename}" unless filename.ends_with? ext
    end
  end
end
