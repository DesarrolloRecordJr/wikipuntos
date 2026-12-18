class CreatePoints < ActiveRecord::Migration[8.1]
  def change
    create_table :points do |t|
      t.string :code, null: false
      t.string :name, null: false
      t.string :address, null: false
      t.string :phone, null: false
      t.string :serial
      t.string :cell
      t.date :retirement_date

      t.references :zone, null: false, foreign_key: true
      t.references :center, null: false, foreign_key: true
      t.references :technology, null: false, foreign_key: true

      t.timestamps
    end
  end
end
