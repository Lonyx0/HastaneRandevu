class Appointment < ApplicationRecord
  belongs_to :doctor
  belongs_to :patient

  validates :appointment_time, presence: true
  validate :doctor_availability

  private

  def doctor_availability
    if doctor.appointments.where(appointment_time: appointment_time).exists?
      errors.add(:appointment_time, "is not available")
    end
  end
end
