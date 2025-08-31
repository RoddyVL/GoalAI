class Session < ApplicationRecord
  belongs_to :goal
  has_many :steps, through: :sessions_steps

  validates :date, :start_time, :end_time, presence: true
end
