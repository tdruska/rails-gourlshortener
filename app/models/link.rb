class Link < ApplicationRecord
  validates :url, presence: true

  scope :processed, -> { where processed: true }
  scope :unprocessed, -> { where processed: false }
end
