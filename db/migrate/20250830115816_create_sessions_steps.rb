class CreateSessionsSteps < ActiveRecord::Migration[7.1]
  def change
    create_table :sessions_steps do |t|
      t.references :session, null: false, foreign_key: true
      t.references :step, null: false, foreign_key: true

      t.timestamps
    end
  end
end
