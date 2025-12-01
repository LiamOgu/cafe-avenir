class CreateCommandes < ActiveRecord::Migration[8.0]
  def change
    create_table :commandes do |t|
      t.string :name, null: false
      t.string :email, null: false
      t.string :phone, null: false
      t.datetime :pickup_at, null: false
      t.text :details, null: false
      t.decimal :total, precision: 8, scale: 2
      t.string :status, null: false, default: "pending"

      t.timestamps
    end

    add_index :commandes, :pickup_at
    add_index :commandes, :status
  end
end

