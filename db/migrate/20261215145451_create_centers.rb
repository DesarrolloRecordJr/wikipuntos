class CreateCenters < ActiveRecord::Migration[8.1]
  def change
    create_table :centers do |t|
      t.string :name, null: false
      t.references :zone, null: false, foreign_key: true

      t.timestamps
    end
  end
end
