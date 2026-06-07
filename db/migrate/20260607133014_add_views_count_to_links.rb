class AddViewsCountToLinks < ActiveRecord::Migration[8.1]
  def change
    add_column :links, :views_count, :integer, default: 0, null: false
  end
end
