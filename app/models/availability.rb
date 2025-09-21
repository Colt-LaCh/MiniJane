class Availability < ApplicationRecord
  belongs_to :practitioner
  validates :start_time, :end_time, presence: true
  validate :end_after_start

  private

  def end_after_start
    if start_time >= end_time
      errors.add(:end_time, "must be after start time")
    end
  end
end
