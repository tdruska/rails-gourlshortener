class Link < ApplicationRecord
  validates :url, presence: true
  validates_uniqueness_of :url
end
