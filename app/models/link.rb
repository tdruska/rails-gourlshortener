class Link < ApplicationRecord
  enum :status, [ :unprocessed, :processing, :processed ]

  validates :url, presence: true
  validates_uniqueness_of :url
end
