class Link < ApplicationRecord
  enum :status, {
    unprocessed: 0,
    processing: 1,
    processed: 2
  }

  validates :url, presence: true
  validates_uniqueness_of :url
end
