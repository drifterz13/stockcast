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
require "test_helper"

class CastTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
