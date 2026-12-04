class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :email, limit: 150, null: false
      t.string :first_name, limit: 150, null: false
      t.string :last_name, limit: 150, null: false
      t.string :document_number, limit: 20, null: false
      t.boolean :active, null: false, default: true

      t.timestamps
    end

    add_index :users, :email, unique: true
    add_index :users, :document_number, unique: true
  end
end
