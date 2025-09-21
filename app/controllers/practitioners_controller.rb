class PractitionersController < ApplicationController
  before_action :set_practitioner, only: %i[ show edit update destroy filter_slots ]
  before_action :require_login, except: [:index, :show]

  # GET /practitioners
  def index
    @practitioners = Practitioner.all
  end

  # GET /practitioners/1
  def show
    @appointment = Appointment.new
  end

  def new
    @practitioner = Practitioner.new
  end

  def edit
    redirect_to practitioners_path, alert: "Not authorized" unless @practitioner.user == current_user
  end

  def update
    if @practitioner.user == current_user
      if @practitioner.update(practitioner_params)
        redirect_to @practitioner, notice: "Profile updated successfully!"
      else
        render :edit, status: :unprocessable_entity
      end
    else
      redirect_to practitioners_path, alert: "Not authorized"
    end
  end

  def destroy
    if @practitioner.user == current_user
      @practitioner.destroy
      redirect_to practitioners_path, notice: "Practitioner deleted."
    else
      redirect_to practitioners_path, alert: "Not authorized"
    end
  end

  def filter_slots
    @practitioner = Practitioner.find(params[:id])
    chosen_date = Date.parse(params[:date]) rescue nil

    @appointment = Appointment.new
    @time_slots =
      if chosen_date
        @practitioner.time_slots.where(day_of_week: chosen_date.wday)
      else
        []
      end

    render turbo_stream: turbo_stream.replace(
      "time-slots",
      partial: "appointments/time_slots",
      locals: {
        appointment: @appointment,
        practitioner: @practitioner,
        time_slots: @time_slots,
        chosen_date: chosen_date  # 👈 pass it down
      }
    )
  end




  private

  def set_practitioner
    @practitioner = Practitioner.find(params[:id])
  end

  def authorize_practitioner
    unless current_user&.role == "practitioner" && @practitioner.user == current_user
      redirect_to root_path, alert: "You are not authorized to edit this profile."
    end
  end

  def practitioner_params
    params.require(:practitioner).permit(:name, :specialty, :bio)
  end

  def require_login
    redirect_to new_session_path, alert: "Please log in" unless session[:user_id]
  end
end
