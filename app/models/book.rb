class Book < ApplicationRecord
  validates :title,  presence: true, length: { maximum: 255 }, uniqueness: { scope: :author }
  validates :author, presence: true, length: { maximum: 255 }

  has_many :comments
end
