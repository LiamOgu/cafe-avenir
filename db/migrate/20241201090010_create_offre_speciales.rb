class CreateOffreSpeciales < ActiveRecord::Migration[8.0]
  def change
    create_table :offre_speciales do |t|
      t.string :title, null: false
      t.text :description
      t.decimal :price, precision: 8, scale: 2, null: false
      t.date :starts_on
      t.date :ends_on
      t.string :eco_tag
      t.boolean :active, null: false, default: true

      t.timestamps
    end

    add_index :offre_speciales, :starts_on
    add_index :offre_speciales, :ends_on
    add_index :offre_speciales, :active
  end
end

