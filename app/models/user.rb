class User < ApplicationRecord
  has_secure_password

  validates :password, length: { minimum: 6 }, if: -> { new_record? || changes[:password_digest] }
  validates :name, presence: true, length: { maximum: 255 }
  validates :email, presence: true, uniqueness: true

  # アップローダークラス(UserImageUploader)をマウント
  mount_uploader :user_image, UserImageUploader

  has_many :comments
end
