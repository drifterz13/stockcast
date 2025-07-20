# == Schema Information
#
# Table name: casts
#
#  id         :integer          not null, primary key
#  name       :string           not null
#  prompt     :text             not null
#  status     :integer          default("in_progress")
#  subtitle   :text
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  catalog_id :integer          not null
#
# Indexes
#
#  index_casts_on_catalog_id  (catalog_id)
#
# Foreign Keys
#
#  catalog_id  (catalog_id => catalogs.id)
#
class Cast < ApplicationRecord
  belongs_to :catalog
  has_one_attached :audio

  enum :status, [:in_progress, :completed, :failed]

  validates :name, presence: true, length: { maximum: 255 }
  validates :subtitle, presence: true, length: { maximum: 1500 }, allow_nil: true
  validates :prompt, presence: true, length: { maximum: 500 }
  validates :status, inclusion: { in: statuses.keys }

  after_create :generate_cast

  private

  def generate_cast
    CastGenerateJob.perform_later(self)
  end
end
