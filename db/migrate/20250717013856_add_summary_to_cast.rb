class AddSummaryToCast < ActiveRecord::Migration[8.0]
  def change
    add_column :casts, :summary, :text
  end
end
