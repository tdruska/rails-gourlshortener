class AddUrlToUrl < ActiveRecord::Migration[8.1]
  def change
    add_column :urls, :url, :string
  end
end
