class DropCarouselSlides < ActiveRecord::Migration[8.1]
  def up
    drop_table :carousel_slides if table_exists?(:carousel_slides)
  end

  def down
    create_table :carousel_slides do |t|
      t.string :title, null: false
      t.string :caption
      t.string :link
      t.integer :position, default: 0, null: false
      t.boolean :active, default: true, null: false

      t.timestamps
    end
    add_index :carousel_slides, :position
    add_index :carousel_slides, :active
  end
end
