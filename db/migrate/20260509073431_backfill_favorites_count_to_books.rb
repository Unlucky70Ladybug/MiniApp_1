class BackfillFavoritesCountToBooks < ActiveRecord::Migration[8.1]
  def up
    Book.find_each do |book|
      Book.reset_counters(book.id, :favorites)
    end
  end

  def down
    # 戻す必要なし
  end
end
