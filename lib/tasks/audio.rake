namespace :audio do
  desc "transcode audio"
  task :transcode, [ :in, :out ] do |task, args|
    require "ffmpeg"

    audio_input = args[:in]
    audio_output = args[:out]

    puts "Start transcoding..."

    command = [
      "-f", "s16le",
      "-ar", "24000",
      "-ac", "1",
      "-i", audio_input,
      audio_output
    ]

    begin
      _, status = FFMPEG.ffmpeg_capture3(*command)
      puts "Transcode done with status: #{status}"
    rescue => e
      puts "Error: #{e.message}"
    end
  end
end
