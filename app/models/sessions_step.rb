class SessionsStep < ApplicationRecord
  belongs_to :session
  belongs_to :step
end
