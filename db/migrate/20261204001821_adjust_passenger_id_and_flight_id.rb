class AdjustPassengerIdAndFlightId < ActiveRecord::Migration[8.1]
  def change
    remove_reference :bookings, :passengers, foreign_key: true
    remove_reference :bookings, :flights, foreign_key: true
    add_reference :bookings, :flight, null: false, foreign_key: true
    add_reference :bookings, :passenger, null: false, foreign_key: true
  end
end
