class OffreSpecialesController < ApplicationController
  before_action :set_offre_speciale, only: %i[show edit update destroy]

  def index
    @offre_speciales = OffreSpeciale.order(created_at: :desc)
  end

  def show; end

  def new
    @offre_speciale = OffreSpeciale.new
  end

  def edit; end

  def create
    @offre_speciale = OffreSpeciale.new(offre_speciale_params)

    if @offre_speciale.save
      redirect_to offre_speciales_path, notice: "Offre spéciale ajoutée."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @offre_speciale.update(offre_speciale_params)
      redirect_to offre_speciales_path, notice: "Offre spéciale mise à jour."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @offre_speciale.destroy
    redirect_to offre_speciales_path, notice: "Offre spéciale supprimée."
  end

  private

  def set_offre_speciale
    @offre_speciale = OffreSpeciale.find(params[:id])
  end

  def offre_speciale_params
    params.require(:offre_speciale).permit(:title, :description, :price, :starts_on, :ends_on, :eco_tag, :active)
  end
end

