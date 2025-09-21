class TimeSlot < ApplicationRecord
  belongs_to :practitioner

  validates :day_of_week, inclusion: { in: 0..6 } # 0 = Sunday, 6 = Saturday
  validates :start_time, :end_time, presence: true
  validate :end_after_start

  def end_after_start
    if start_time >= end_time
      errors.add(:end_time, "must be after start time")
    end
  end

  # Helper to show a human-friendly label
  def label
    "#{Date::DAYNAMES[day_of_week]}: #{start_time.strftime("%I:%M %p")} - #{end_time.strftime("%I:%M %p")}"
  end
end