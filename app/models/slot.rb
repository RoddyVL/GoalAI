class Slot < ApplicationRecord
  belongs_to :goal

  validates :day_of_week, presence: true, numericality: { only_integer: true }
  validates :start_time, :end_time, presence: true
end
