json.extract! appointment, :id, :practitioner_id, :patient_id, :start_time, :end_time, :created_at, :updated_at
json.url appointment_url(appointment, format: :json)
