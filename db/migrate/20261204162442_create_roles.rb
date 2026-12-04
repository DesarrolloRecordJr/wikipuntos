class CreateRoles < ActiveRecord::Migration[8.1]
  def change
    create_table :roles do |t|
      t.integer :code, null: false
      t.string :description, limit: 150, null: false

      t.timestamps
    end

    add_index :roles, :code, unique: true
  end
end