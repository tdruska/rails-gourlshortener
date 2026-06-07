class RemoveViewCountFromLinks < ActiveRecord::Migration[8.1]
  def change
    remove_column :links, :view_count
  end
end
