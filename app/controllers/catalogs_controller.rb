class CatalogsController < ApplicationController
  def index
    @catalogs = Catalog.all
  end

  def new
    @catalog = Catalog.new
  end

  def create
    @catalog = Catalog.new(catalog_params)
    respond_to do |format|
      if @catalog.save
        format.html { redirect_to catalogs_url, notice: "Catalog is successfully created" }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.turbo_stream do
          render turbo_stream: turbo_stream.update(
            @catalog,
            partial: "form",
            locals: { catalog: @catalog },
          )
        end
      end
    end
  end

  private

  def catalog_params
    params.expect(catalog: [:name, :description])
  end
end
