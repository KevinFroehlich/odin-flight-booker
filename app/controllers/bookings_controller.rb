class BookingsController < ApplicationController
  def new
    @booking = Booking.new(flight_id: params[:flight_id])
    @flight = Flight.find(params[:flight_id])
    params[:passengers].to_i.times { @booking.booking_passengers.build.build_passenger }
  end

 def create
  @booking = Booking.new(booking_params)

  if @booking.save
    @booking.passengers.each do |passenger|
      PassengerMailer.with(passenger: passenger).confirmation_mail.deliver_later
    end

    respond_to do |format|
      format.html do
        redirect_to booking_url(@booking),
                    notice: "Booking was successfully created."
      end

      format.json do
        render :show, status: :created, location: @booking
      end
    end
  else
    respond_to do |format|
      format.html { render :new, status: :unprocessable_entity }
      format.json do
        render json: @booking.errors, status: :unprocessable_entity
      end
    end
  end
end
  def show
    @booking = Booking.find(params[:id])
  end


  private
  def booking_params
    params.expect(booking: [ :flight_id, booking_passengers_attributes: [ [ passenger_attributes: [ :name, :email ] ] ] ])
  end
end
