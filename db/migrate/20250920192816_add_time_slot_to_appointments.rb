class AddTimeSlotToAppointments < ActiveRecord::Migration[8.0]
  def change
    add_reference :appointments, :time_slot, foreign_key: true, null: true
  end
end
