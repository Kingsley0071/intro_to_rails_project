class User < ApplicationRecord
  has_many :bookmarks, dependent: :destroy
  has_many :bookmarked_cities, through: :bookmarks, source: :city
  has_many :cities, through: :bookmarks
  # Model validations
  validates :name, presence: true
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
end
