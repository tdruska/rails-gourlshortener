class CreateViews < ActiveRecord::Migration[8.1]
  def change
    create_table :views do |t|
      t.references :link, null: false, foreign_key: true

      t.timestamps
    end
  end
end
