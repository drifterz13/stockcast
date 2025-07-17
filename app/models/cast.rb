# == Schema Information
#
# Table name: casts
#
#  id         :integer          not null, primary key
#  name       :string           not null
#  prompt     :text             not null
#  status     :integer          default("in_progress")
#  summary    :text
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
class Cast < ApplicationRecord
  has_one_attached :audio

  enum :status, [ :in_progress, :completed, :failed ]

  validates :name, presence: true, length: { maximum: 255 }
  validates :prompt, presence: true, length: { maximum: 500 }
  validates :status, inclusion: { in: statuses.keys }

  after_create :generate_cast

  private

  def generate_cast
    CastGenerateJob.perform_later(self)
  end
end
