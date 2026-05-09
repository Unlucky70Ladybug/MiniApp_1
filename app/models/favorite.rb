class Favorite < ApplicationRecord
  validates :user_id, uniqueness: { scope: :book_id }
  validate :favorite_books_limit, on: :create

  belongs_to :user
  belongs_to :book, counter_cache: :count_of_favorites

  private

  def favorite_books_limit
    if user.favorites.count >= 9
      errors.add(:base, 'お気に入り登録は9冊までです')
    end
  end
end
