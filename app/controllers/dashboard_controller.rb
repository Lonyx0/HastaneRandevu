class DashboardController < ApplicationController
  before_action :authenticate_user!

  def index
    if current_user.admin?
      @total_doctors = Doctor.count
      @total_patients = Patient.count
      @total_appointments = Appointment.count
      render "admin_dashboard"
    elsif current_user.doctor?
      @doctor = current_user.doctor
      @appointments = @doctor ? @doctor.appointments : []
      render "doctor_dashboard"
    elsif current_user.patient?
      @patient = current_user.patient
      @appointments = @patient ? @patient.appointments : []
      render "patient_dashboard"
    end
  end
end
