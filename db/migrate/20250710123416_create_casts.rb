class CreateCasts < ActiveRecord::Migration[8.0]
  def change
    create_table :casts do |t|
      t.string :name, null: false
      t.text :prompt, null: false
      t.text :generated_cast
      t.integer :status, default: 0 # 0: pending, 1: in_progress, 2: completed, 3: failed
      t.string :url

      t.timestamps
    end
  end
end
