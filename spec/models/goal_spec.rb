require 'rails_helper'

RSpec.describe Goal, type: :model do
  describe "validations" do
    subject { build(:goal) }

    it { should validate_presence_of(:description) }
    it { should validate_presence_of(:title) }
    it {
      should validate_uniqueness_of(:title)
        .case_insensitive
        .scoped_to(:user_id)
      }
  end

  describe "associations" do
    it { should have_many(:mentors) }
    it { should have_many(:steps) }
    it { should have_many(:slots) }
    it { should have_many(:sessions) }
    it { should have_many(:fears) }
    it { should have_many(:trackings) }
  end
end
