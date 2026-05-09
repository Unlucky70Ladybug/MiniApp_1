class Book < ApplicationRecord
  validates :title,  presence: true, length: { maximum: 255 }, uniqueness: { scope: :author }
  validates :author, presence: true, length: { maximum: 255 }

  has_many :comments, dependent: :destroy

  has_many :favorites, dependent: :destroy
  has_many :favored_users, through: :favorites, source: :user

  has_many :interests, dependent: :destroy
  has_many :interested_books, through: :interests, source: :user
end
