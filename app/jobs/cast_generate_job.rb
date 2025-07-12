class CastGenerateJob < ApplicationJob
  queue_as :default

  def perform(*args)
    cast = args

    cast_gen = CastGenService.new
    cast_gen.call(cast)
  end
end
