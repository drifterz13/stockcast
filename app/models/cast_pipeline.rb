class CastPipeline
  def initialize(cast:, api_client: Google::ApiClient.new)
    @cast = cast
    @api_client = api_client
  end

  def process
    content = @api_client.text_generator.generate_from(@cast.prompt)
    @cast.update!(subtitle: content)

    audio_data = @api_client.speech_generator.generate_from(content)
    process_transcode(audio_data)
  end

  private

  def process_transcode(data)
    Audio.create_tmp_path

    pcm_filename = "#{Audio::TEMP_PATH}/cast_#{@cast.id}.pcm"
    Audio.to_pcm(data:, filename: pcm_filename)

    AudioTranscodeJob.perform_later(@cast.id, pcm_filename)
  end
end
