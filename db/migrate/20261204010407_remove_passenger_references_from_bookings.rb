class RemovePassengerReferencesFromBookings < ActiveRecord::Migration[8.1]
  def change
    remove_reference :bookings, :passenger, foreign_key: true
  end
end
