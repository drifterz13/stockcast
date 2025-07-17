require "ostruct"

module Google
  class MockApiClient
    def text_generator
      generator = OpenStruct.new
      generator.define_singleton_method(:generate_from) do |_|
        "mock content"
      end
      generator
    end

    def speech_generator
      generator = OpenStruct.new
      generator.define_singleton_method(:generate_from) do |_|
        File.binread "test/fixtures/files/audio.b64"
      end
      generator
    end
  end
end
