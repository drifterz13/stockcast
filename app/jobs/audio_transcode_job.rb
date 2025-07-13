class AudioTranscodeJob < ApplicationJob
  queue_as :default

  def perform(data, cast:)
    begin
      transcoder = Transcoder.new(cast)
      transcoder.transcode(data)

      cast.audio.attach(
        io: File.open(out_path),
        filename: filename,
        content_type: "audio/wav",
      )
      cast.update!(status: Cast.statuses["compelted"])
    rescue => e
      Rails.logger.error "Error during transcoding cast id #{cast.id}: #{e.message}"
      cast.update!(status: Cast.statuses["failed"])
    end
  end
end
