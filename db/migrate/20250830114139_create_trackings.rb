class CreateTrackings < ActiveRecord::Migration[7.1]
  def change
    create_table :trackings do |t|
      t.date :date
      t.text :result
      t.text :obstacle
      t.text :adjustment
      t.references :goal, null: false, foreign_key: true

      t.timestamps
    end
  end
end
