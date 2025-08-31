class Fear < ApplicationRecord
  belongs_to :goal

  validates :title, presence: true, uniqueness: { scope: :goal_id }
  validates :description, :status, presence: true
end
