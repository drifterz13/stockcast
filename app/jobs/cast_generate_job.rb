class CastGenerateJob < ApplicationJob
  queue_as :default

  def perform(cast)
    Rails.logger.info "Start generating cast..."

    begin
      pipeline = CastPipeline.new(
        text_generator: GoogleApiClient.new.text_generator,
        speech_generator: GoogleApiClient.new.speech_generator,
        transcoder: Transcoder.new,
      )

      pipeline.process(cast)

      Rails.logger.info "Successfully generate cast for cast id: #{cast.id}"
    rescue => e
      puts "Error during generating case: #{e.message}"
      cast.update!(status: Cast.statuses["failed"])
    end
  end
end
