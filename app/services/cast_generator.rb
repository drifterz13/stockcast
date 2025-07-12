class CastGenerator
  def initialize(text_gen = TextGenerator.new, speech_gen = SpeechGenerator.new)
    @text_gen = text_gen
    @speech_gen = speech_gen
  end

  def call(cast)
    puts "Generating content..."
    text_content = @text_gen.call(cast.prompt)

    puts "Content: #{text_content}"

    puts "Generating TTS..."
    data = @speech_gen.call(text_content)

    puts "Transcoding..."
    audio_path = Transcoder.transcode(
      Base64.encode64(data)
    )
    puts "Transcode success. File can be found at: #{audio_path}"
  end
end
