class CastPipeline
  def initialize(cast:, api_client: GoogleApiClient.new)
    @cast = cast
    @api_client = api_client
  end

  def process
    content = @api_client.text_generator.generate_from(@cast.prompt)
    @cast.update!(summary: content)

    audio_data = @api_client.speech_generator.generate_from(content)
    process_transcode(audio_data)
  end

  private

  def process_transcode(data)
    AudioTranscodeJob.perform_later(data, cast: @cast)
  end
end
