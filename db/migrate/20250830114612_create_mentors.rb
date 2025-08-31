class CreateMentors < ActiveRecord::Migration[7.1]
  def change
    create_table :mentors do |t|
      t.string :full_name
      t.text :philosophy
      t.text :principle
      t.references :goal, null: false, foreign_key: true

      t.timestamps
    end
  end
end
