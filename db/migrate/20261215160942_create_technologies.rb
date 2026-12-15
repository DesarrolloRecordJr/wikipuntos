class CreateTechnologies < ActiveRecord::Migration[8.1]
  def change
    create_table :technologies do |t|
      t.string :name, null: false, limit: 150
      t.text :description

      t.timestamps
    end

    add_index :technologies, :name, unique: true
  end
end
