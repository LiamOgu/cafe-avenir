class ReservationsController < ApplicationController
  before_action :set_reservation, only: %i[show edit update destroy]

  def index
    @reservations = Reservation.order(reserved_at: :desc)
  end

  def show; end

  def new
    @reservation = Reservation.new(reserved_at: Time.zone.now.change(min: 0) + 2.hours, party_size: 2)
  end

  def edit; end

  def create
    @reservation = Reservation.new(reservation_params)

    if @reservation.save
      redirect_to reservations_path, notice: "Réservation enregistrée."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @reservation.update(reservation_params)
      redirect_to reservations_path, notice: "Réservation mise à jour."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @reservation.destroy
    redirect_to reservations_path, notice: "Réservation supprimée."
  end

  private

  def set_reservation
    @reservation = Reservation.find(params[:id])
  end

  def reservation_params
    params.require(:reservation).permit(:name, :email, :phone, :reserved_at, :party_size, :notes, :status)
  end
end

