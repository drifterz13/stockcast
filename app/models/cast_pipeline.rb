class CastPipeline
  def initialize(text_generator:, speech_generator:, transcoder:)
    @text_generator = text_generator
    @speech_generator = speech_generator
    @transcoder = transcoder
  end

  def process(cast)
    Rails.logger.info "Generating cast content..."
    content = generate_content(cast)

    Rails.logger.info "Generating speech audio..."
    audio_data = generate_speech(content)

    filename = "#{cast.id}_cast_#{cast.name}.wav"
    out_path = "tmp/media/#{filename}"

    Rails.logger.info "Transcoding audio..."
    transcode(data: audio_data, out: out_path)

    cast.audio.attach(
      io: File.open(out_path),
      filename: filename,
      content_type: "audio/wav",
    )
    cast.update(status: Cast.statuses["completed"])
  end

  private

  def generate_content(cast)
    @text_generator.generate(cast.prompt)
  end

  def generate_speech(content)
    @speech_generator.generate(content)
  end

  def transcode(data:, out:)
    @transcoder.transcode(data:, out:)
  end
end
