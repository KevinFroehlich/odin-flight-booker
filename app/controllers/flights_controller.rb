class FlightsController < ApplicationController
 def index
  @flight_dates = Flight.order(:start_datetime)
                        .pluck(:start_datetime)
                        .map(&:to_date)
                        .uniq

  if params[:departure_date].present?
    @flights = Flight.where(
      departure_airport_id: params[:departure_airport_id],
      arrival_airport_id: params[:arrival_airport_id],
      start_datetime: Date.parse(params[:departure_date]).all_day
    )
    @passengers = params[:passengers]
  end
end
end
