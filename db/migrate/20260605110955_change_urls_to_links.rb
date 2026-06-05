class ChangeUrlsToLinks < ActiveRecord::Migration[8.1]
  def change
    rename_table :urls, :links
  end
end
