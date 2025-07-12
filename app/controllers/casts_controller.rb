class CastsController < ApplicationController
  def index
    @casts = Cast.find
  end

  def new
    @cast = Cast.new
    # 1. Create from to prompts
    # 2. Once submiited, generate text for cast.
    # 3. Generate casst from text.
  end

  def create
    @cast = Cast.new(cast_params)
    respond_to do |format|
      if @cast.save
        format.html { redirect_to casts_url, status: :created, notice: "Cast is successfully created!" }
      else
        format.html { render :new }
        format.turbo_stream do
          render turbo_stream: turbo_stream.update(
            @cast,
            partial: "form",
            locals: { cast: @cast },
          )
        end
      end
    end
  end

  private

  def cast_params
    params.expect(cast: [ :name, :prompt ])
  end
end
