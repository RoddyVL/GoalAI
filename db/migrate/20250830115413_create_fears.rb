class CreateFears < ActiveRecord::Migration[7.1]
  def change
    create_table :fears do |t|
      t.string :title
      t.text :description
      t.text :solution
      t.integer :status
      t.references :goal, null: false, foreign_key: true

      t.timestamps
    end
  end
end
