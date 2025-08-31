class Step < ApplicationRecord
  belongs_to :goal

  validates :description, :completed, presence: true
  validates :duration, presence: true, numericality: { only_integer: true }
end
