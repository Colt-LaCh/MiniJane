class Appointment < ApplicationRecord
  belongs_to :practitioner
  belongs_to :patient
  belongs_to :time_slot, optional: true
end