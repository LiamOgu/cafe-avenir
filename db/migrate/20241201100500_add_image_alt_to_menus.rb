class AddImageAltToMenus < ActiveRecord::Migration[8.0]
  def change
    add_column :menus, :image_alt, :string
  end
end


