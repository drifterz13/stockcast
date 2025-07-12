class RemoveUrlFromCast < ActiveRecord::Migration[8.0]
  def change
    remove_column :casts, :url, :string
  end
end
