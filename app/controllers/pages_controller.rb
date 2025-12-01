class PagesController < ApplicationController
  def home
    @today_menus = Menu.available_today
    @highlighted_offers = OffreSpeciale.current.limit(3)
  end

  def history; end
end

