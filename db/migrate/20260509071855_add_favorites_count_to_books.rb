class AddFavoritesCountToBooks < ActiveRecord::Migration[8.1]
  def change
    add_column :books, :count_of_favorites, :integer, default: 0, null: false
  end
end
