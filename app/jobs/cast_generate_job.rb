class CastGenerateJob < ApplicationJob
  queue_as :default

  def perform(cast)
    begin
      pipeline = CastPipeline.new(cast:, api_client: Google::MockApiClient.new)
      pipeline.process
    rescue => e
      Rails.logger.error "Error during generate cast for cast id #{cast.id}: #{e.message}"
      cast.update!(status: Cast.statuses["failed"])
    end
  end
end
