class Link < ApplicationRecord
  enum :status, {
    unprocessed: 0,
    processing: 1,
    processed: 2,
    failed_processing: 3
  }

  validates :url, presence: true
  validates_uniqueness_of :url

  has_many :views

  scope :keyed, ->(base62_key) { where "id = ?", Base62.decode(base62_key) }

  def key
    Base62.encode(id)
  end
end
