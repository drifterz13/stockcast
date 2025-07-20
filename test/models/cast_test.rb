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
require "test_helper"

class CastTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
