class Interest < ApplicationRecord
  validates :user_id, uniqueness: { scope: :book_id }

  belongs_to :user
  belongs_to :book, counter_cache: :count_of_interests
end
