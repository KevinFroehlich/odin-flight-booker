class BookingsController < ApplicationController
  def new
    @booking = Booking.new(flight_id: params[:flight_id])
    params[:passengers].to_i.times { @booking.booking_passengers.build.build_passenger }
  end

  def create
    @booking = Booking.new(booking_params)

    if @booking.save
      redirect_to flights_path
    else
      render :new, status: :unprocessable_entity
    end
  end


  private
  def booking_params
    params.expect(booking: [ :flight_id, booking_passengers_attributes: [ [ passenger_attributes: [ :name, :email ] ] ] ])
  end
end
