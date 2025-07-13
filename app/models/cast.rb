class Cast < ApplicationRecord
  has_one_attached :audio

  enum :status, [:in_progress, :completed, :failed]

  validates :name, presence: true, length: { maximum: 255 }
  validates :prompt, presence: true, length: { maximum: 500 }
  validates :status, inclusion: { in: statuses.keys }

  after_create :generate_cast

  private

  def generate_cast
    CastGenerateJob.perform_later(self)
  end
end
