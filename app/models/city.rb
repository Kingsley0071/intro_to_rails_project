class City < ApplicationRecord
    has_many :weather_reports, dependent: :destroy
    has_many :bookmarks, dependent: :destroy
    has_many :users_who_bookmarked, through: :bookmarks, source: :user
    has_many :users, through: :bookmarks
    # Model validations
    validates :name, presence: true
    validates :country, presence: true
    validates :latitude, presence: true
    validates :longitude, presence: true
end
