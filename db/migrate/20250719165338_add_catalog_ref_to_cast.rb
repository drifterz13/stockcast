class AddCatalogRefToCast < ActiveRecord::Migration[8.0]
  def change
    add_reference :casts, :cast, null: false, foreign_key: true
  end
end
