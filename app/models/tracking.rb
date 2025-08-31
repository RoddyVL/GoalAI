class Tracking < ApplicationRecord
  belongs_to :goal

  validates :date, :result, presence: true
end
