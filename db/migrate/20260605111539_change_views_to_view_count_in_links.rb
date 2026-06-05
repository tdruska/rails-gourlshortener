class ChangeViewsToViewCountInLinks < ActiveRecord::Migration[8.1]
  def change
    rename_column :links, :views, :view_count
  end
end
