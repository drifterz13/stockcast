class RenameSummaryToSubtitleInCasts < ActiveRecord::Migration[8.0]
  def change
    rename_column :casts, :summary, :subtitle
  end
end
