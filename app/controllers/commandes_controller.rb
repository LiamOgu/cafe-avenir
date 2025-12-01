class CommandesController < ApplicationController
  before_action :set_commande, only: %i[show edit update destroy]

  def index
    @commandes = Commande.order(pickup_at: :desc)
  end

  def show; end

  def new
    @commande = Commande.new(pickup_at: Time.zone.now.change(min: 0) + 1.hour)
  end

  def edit; end

  def create
    @commande = Commande.new(commande_params)

    if @commande.save
      redirect_to commandes_path, notice: "Commande enregistrée."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @commande.update(commande_params)
      redirect_to commandes_path, notice: "Commande mise à jour."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @commande.destroy
    redirect_to commandes_path, notice: "Commande supprimée."
  end

  private

  def set_commande
    @commande = Commande.find(params[:id])
  end

  def commande_params
    params.require(:commande).permit(:name, :email, :phone, :pickup_at, :details, :total, :status)
  end
end

