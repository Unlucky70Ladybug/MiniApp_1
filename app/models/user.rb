class User < ApplicationRecord
  has_secure_password

  validates :password, length: { minimum: 6 }, if: -> { new_record? || changes[:password_digest] }
  validates :name, presence: true, length: { maximum: 255 }
  validates :email, presence: true, uniqueness: true

  # アップローダークラス(UserImageUploader)をマウント
  mount_uploader :user_image, UserImageUploader

  has_many :comments, dependent: :destroy


  has_many :favorites, dependent: :destroy
  has_many :favorite_books, through: :favorites, source: :book

  has_many :interests, dependent: :destroy
  has_many :interest_books, through: :interests, source: :book

  def own?(object)
    # 左：id（例：1）
    # 右：object&.user_id（例：1 または nil）
    id == object&.user_id
  end
end
