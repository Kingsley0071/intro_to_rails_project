class Bookmark < ApplicationRecord
  belongs_to :user
  belongs_to :city
  # Model validations
  validates :user_id, uniqueness: { scope: :city_id }
end
