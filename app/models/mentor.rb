class Mentor < ApplicationRecord
  belongs_to :goal
  validates :full_name, :philosophy, :principle, presence: true
  validates :full_name, uniqueness: { scope: :goal_id, case_sensitive: false }
end
