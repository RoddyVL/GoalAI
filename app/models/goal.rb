class Goal < ApplicationRecord
  belongs_to :user
  has_many :mentors
  has_many :steps
  has_many :slots
  has_many :sessions
  has_many :fears
  has_many :trackings

  validates :title, :description, presence: true
  validates :title, uniqueness: { scope: :user_id, case_sensitive: false }
end
