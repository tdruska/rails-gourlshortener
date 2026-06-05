class AddProcessedToLinks < ActiveRecord::Migration[8.1]
  def change
    add_column :links, :processed, :boolean, default: false
  end
end
