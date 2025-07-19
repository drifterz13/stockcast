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
require "test_helper"

class CastTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
