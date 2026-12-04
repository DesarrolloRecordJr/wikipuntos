class CreateZones < ActiveRecord::Migration[8.1]
  def change
    create_table :zones do |t|
      t.integer :code, null: false
      t.string :name, limit: 150, null: false

      t.timestamps
    end

    add_index :zones, :code, unique: true
    add_index :zones, :name, unique: true
  end
end
