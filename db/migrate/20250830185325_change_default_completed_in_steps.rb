class ChangeDefaultCompletedInSteps < ActiveRecord::Migration[7.1]
  def change
    change_column_default :steps, :completed, from: nil, to: false
  end
end
