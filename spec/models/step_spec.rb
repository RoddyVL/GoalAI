require 'rails_helper'

RSpec.describe Step, type: :model do
  subject{build(:step)}
  describe "validations" do
    it { should validate_presence_of(:description) }
    it { should validate_presence_of(:completed) }
    it "default value for completed should be false" do
      expect(subject.completed).to eq(false)
    end
    it { should validate_numericality_of(:duration) }
  end

  describe "associations" do
    it { should belong_to(:goal) }
  end
end
