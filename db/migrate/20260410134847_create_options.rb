class CreateOptions < ActiveRecord::Migration[8.1]
  def change
    create_table :options do |t|
      t.string :name
      t.references :poll, null: false, foreign_key: true
      t.integer :votes

      t.timestamps
    end
  end
end
