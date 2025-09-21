class User < ApplicationRecord
  has_secure_password

  has_one :practitioner, dependent: :destroy
  has_one :patient, dependent: :destroy

  validates :email, presence: true, uniqueness: true
  validates :role, presence: true, inclusion: { in: %w[practitioner patient] }
  validates :name, presence: true   # ✅ require name
end


class Practitioner < ApplicationRecord
  belongs_to :user
  has_many :appointments
end

class Patient < ApplicationRecord
  belongs_to :user
  has_many :appointments
end

class Appointment < ApplicationRecord
  belongs_to :practitioner
  belongs_to :patient
end