class AudioTranscodeJob < ApplicationJob
  queue_as :default

  def perform(cast_id, audio_filename)
    begin
      transcoder = Audio::Transcoder.new

      trancoded_filename = audio_filename.sub(/\.pcm$/, ".wav")
      transcoder.transcode(
        from: audio_filename,
        to: trancoded_filename,
      )

      cast = Cast.find cast_id
      ActiveRecord::Base.transaction do
        cast.audio.attach(
          io: File.open(trancoded_filename),
          filename: trancoded_filename,
          content_type: "audio/wav",
        )
        cast.update!(status: Cast.statuses["completed"])
      end
    rescue => e
      Rails.logger.error "Error during transcoding cast id #{cast_id}: #{e.message}"
      Cast.update(cast_id, status: Cast.statuses["failed"])
    end
  end
end
