class CastsController < ApplicationController
  def index
    @catalog = Catalog.find params[:catalog_id]
    @casts = Cast.where(catalog: @catalog)
  end

  def new
    @cast = Cast.new
    @catalog = Catalog.find(params[:catalog_id])
  end

  def show
    @cast = Cast.find(params[:id])
  end

  def create
    @catalog = Catalog.find(params[:catalog_id])
    @cast = @catalog.casts.build(cast_params)

    respond_to do |format|
      if @cast.save
        format.html { redirect_to catalog_casts_path(@catalog), notice: "Cast is successfully created!" }
      else
        format.html { render :new }
        format.turbo_stream do
          render turbo_stream: turbo_stream.update(
            @cast,
            partial: "form",
            locals: { cast: @cast, catalog: @catalog },
          )
        end
      end
    end
  end

  private

  def cast_params
    params.expect(cast: [:name, :prompt])
  end
end
