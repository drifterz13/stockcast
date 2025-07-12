class Cast < ApplicationRecord
  enum :status, [ :pending, :in_progress, :completed, :failed ]

  validates :name, presence: true, length: { maximum: 255 }
  validates :prompt, presence: true, length: { maximum: 500 }
  validates :url, format: URI::DEFAULT_PARSER.make_regexp(%w[http https]), allow_blank: true
  validates :generated_cast, length: { maximum: 5000 }, allow_blank: true
  validates :status, inclusion: { in: statuses.keys }
end
