class AppointmentsController < ApplicationController
  before_action :set_appointment, only: %i[ show edit update destroy ]

  # GET /appointments
  def index
    if current_user&.role == "practitioner"
      @appointments = Appointment.where(practitioner: current_user.practitioner)
    elsif current_user&.role == "patient"
      @appointments = Appointment.where(patient: current_user.patient)
    else
      @appointments = Appointment.none
    end
  end

  # GET /appointments/1
  def show
    if current_user&.role == "practitioner"
      redirect_to appointments_path, alert: "Not authorized" unless @appointment.practitioner == current_user.practitioner
    elsif current_user&.role == "patient"
      redirect_to appointments_path, alert: "Not authorized" unless @appointment.patient == current_user.patient
    else
      redirect_to root_path, alert: "You must be logged in"
    end
  end

def new
  if current_user&.role == "practitioner"
    redirect_to appointments_path, alert: "Practitioners cannot book appointments"
  else
    @appointment = Appointment.new
    @practitioner = Practitioner.find(params[:practitioner_id]) if params[:practitioner_id]

    if params[:date].present? && @practitioner
      chosen_date = Date.parse(params[:date]) rescue nil
      @time_slots = @practitioner.time_slots.where(day_of_week: chosen_date.wday) if chosen_date
    else
      @time_slots = []
    end
  end
end


def create
  if current_user&.role == "patient"
    @practitioner = Practitioner.find(params[:practitioner_id])
    @appointment = @practitioner.appointments.build(appointment_params)
    @appointment.patient = current_user.patient

    if @appointment.time_slot
      chosen_date = Date.parse(params[:appointment][:date]) rescue nil
      slot = @appointment.time_slot

      # make sure day matches
      if chosen_date && slot.day_of_week != chosen_date.wday
        @appointment.errors.add(:time_slot_id, "is not available on that date")
        render :new, status: :unprocessable_entity and return
      end

      # copy slot times onto that date
    end

    if @appointment.save
      redirect_to practitioner_path(@practitioner), notice: "Appointment booked!"
    else
      render :new, status: :unprocessable_entity
    end
  else
    redirect_to root_path, alert: "Only patients can book appointments."
  end
end





  # GET /appointments/1/edit
  def edit
  end

  # PATCH/PUT /appointments/1
  def update
    if @appointment.update(appointment_params)
      redirect_to @appointment, notice: "Appointment was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /appointments/1
  def destroy
    @appointment.destroy
    redirect_to appointments_path, notice: "Appointment was successfully destroyed.", status: :see_other
  end

  private

  def set_appointment
    @appointment = Appointment.find(params[:id])
  end

  def available_slots
    practitioner = Practitioner.find(params[:practitioner_id])
    chosen_date = Date.parse(params[:date]) rescue nil

    if chosen_date
      slots = practitioner.time_slots.where(day_of_week: chosen_date.wday)
      render json: slots.map { |s| { id: s.id, label: s.label } }
    else
      render json: []
    end
  end

  def appointment_params
    params.require(:appointment).permit(
      :practitioner_id,
      :patient_id,
      :time_slot_id,
      :date
    )
  end
end
