class RemoveGeneratedCastField < ActiveRecord::Migration[8.0]
  def change
    remove_column :casts, :generated_cast, :text
  end
end
