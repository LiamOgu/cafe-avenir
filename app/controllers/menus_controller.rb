class MenusController < ApplicationController
  before_action :set_menu, only: %i[show edit update destroy]

  def index
    @menus = Menu.order(available_on: :desc)
  end

  def show; end

  def new
    @menu = Menu.new(available_on: Date.current)
  end

  def edit; end

  def create
    @menu = Menu.new(menu_params)

    if @menu.save
      redirect_to menus_path, notice: "Menu créé avec succès."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @menu.update(menu_params)
      redirect_to menus_path, notice: "Menu mis à jour."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @menu.destroy
    redirect_to menus_path, notice: "Menu supprimé."
  end

  private

  def set_menu
    @menu = Menu.find(params[:id])
  end

  def menu_params
    params.require(:menu).permit(:title, :description, :available_on, :available, :image, :image_alt)
  end
end

