class AppointmentsController < ApplicationController
  before_action :authenticate_user!

  def index
    # Admin sees all, Doctor sees theirs, Patient sees theirs
    if current_user.admin?
      @appointments = Appointment.all
    elsif current_user.doctor?
      @appointments = current_user.doctor.appointments
    elsif current_user.patient?
      @appointments = current_user.patient.appointments
    end
  end

  def new
    @doctor = Doctor.find(params[:doctor_id])
    @appointment = Appointment.new
  end

  def create
    @doctor = Doctor.find(params[:doctor_id])
    @appointment = Appointment.new(appointment_params)
    @appointment.doctor = @doctor
    @appointment.patient = current_user.patient

    if @appointment.save
      redirect_to dashboard_path, notice: "Appointment was successfully created."
    else
      render :new
    end
  end

  private

  def appointment_params
    params.require(:appointment).permit(:appointment_time)
  end
end
