class RemoveProcessedFromLinks < ActiveRecord::Migration[8.1]
  def change
    remove_column :links, :processed
  end
end
