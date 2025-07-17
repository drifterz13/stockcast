module Audio
  TEMP_PATH = "/tmp/media"

  def self.to_pcm(data:, filename:)
    File.open(filename, "wb") do |file|
      decoded_audio = Base64.decode64 data
      file.write decoded_audio
    end
  end

  def self.create_tmp_path
    if not Dir.exist? TEMP_PATH
      Dir.mkdir TEMP_PATH
    end
  end
end
