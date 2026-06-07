class Link < ApplicationRecord
  enum :status, [ :unprocessed, :processing, :processed ], default: :unprocessed

  validates :url, presence: true
  validates_uniqueness_of :url
end
