class AudioTranscodeJob < ApplicationJob
  queue_as :default

  def perform(data, cast:)
    begin
      transcoder = Transcoder.new(cast)
      transcoder.transcode(data)

      ActiveRecord::Base::transaction do
        cast.audio.attach(
          io: File.open(transcoder.transcode_file_path),
          filename: transcoder.wav_file_name,
          content_type: "audio/wav",
        )
        cast.update!(status: Cast.statuses["completed"])
      end
    rescue => e
      Rails.logger.error "Error during transcoding cast id #{cast.id}: #{e.message}"
      cast.update!(status: Cast.statuses["failed"])
    end
  end
end
