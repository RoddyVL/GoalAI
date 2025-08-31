require 'rails_helper'

RSpec.describe Mentor, type: :model do
  subject { build(:mentor) }

  describe "validations" do
    it { should validate_presence_of(:philosophy) }
    it { should validate_presence_of(:principle)}
    it { should validate_presence_of(:full_name) }
    it { should validate_uniqueness_of(:full_name)
        .case_insensitive
        .scoped_to(:goal_id)
     }
  end

  describe "associations" do
    it { should belong_to(:goal) }
  end
end
