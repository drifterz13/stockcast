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
#  cast_id    :integer          not null
#
# Indexes
#
#  index_casts_on_cast_id  (cast_id)
#
# Foreign Keys
#
#  cast_id  (cast_id => casts.id)
#
class Cast < ApplicationRecord
  belongs_to :catalog
  has_one_attached :audio

  enum :status, [ :in_progress, :completed, :failed ]

  validates :name, presence: true, length: { maximum: 255 }
  validates :summary, presence: true, length: { maximum: 500 }
  validates :prompt, presence: true, length: { maximum: 500 }
  validates :status, inclusion: { in: statuses.keys }

  after_create :generate_cast

  private

  def generate_cast
    CastGenerateJob.perform_later(self)
  end
end
