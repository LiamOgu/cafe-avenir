class CreateReservations < ActiveRecord::Migration[8.0]
  def change
    create_table :reservations do |t|
      t.string :name, null: false
      t.string :email, null: false
      t.string :phone, null: false
      t.datetime :reserved_at, null: false
      t.integer :party_size, null: false, default: 2
      t.text :notes
      t.string :status, null: false, default: "pending"

      t.timestamps
    end

    add_index :reservations, :reserved_at
    add_index :reservations, :status
    add_index :reservations, %i[email reserved_at], unique: true
  end
end

