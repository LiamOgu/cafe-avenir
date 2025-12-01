class CreateMenus < ActiveRecord::Migration[8.0]
  def change
    create_table :menus do |t|
      t.string :title, null: false
      t.text :description
      t.date :available_on, null: false
      t.boolean :available, null: false, default: true

      t.timestamps
    end

    add_index :menus, :available_on
    add_index :menus, :available
  end
end

