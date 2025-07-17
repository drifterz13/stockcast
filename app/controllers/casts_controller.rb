class CastsController < ApplicationController
  def index
    @casts = Cast.all
  end

  def new
    @cast = Cast.new
  end

  def show
    @cast = Cast.find(params[:id])
  end

  def create
    @cast = Cast.new(cast_params)
    respond_to do |format|
      if @cast.save
        format.html { redirect_to casts_url, notice: "Cast is successfully created!" }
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
