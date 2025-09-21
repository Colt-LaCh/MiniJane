class PatientsController < ApplicationController
  before_action :set_patient, only: %i[ show edit update destroy ]
  before_action :require_login, except: [:index, :show]

  def index
    if current_user&.role == "practitioner"
      redirect_to root_path, alert: "Practitioners cannot view all patients"
    else
      redirect_to patient_path(current_user.patient) if current_user&.role == "patient"
    end
  end

  def show
    if current_user&.role == "patient"
      redirect_to root_path, alert: "Not authorized" unless @patient == current_user.patient
    elsif current_user&.role == "practitioner"
      redirect_to root_path, alert: "Not authorized"
    end
  end

  # GET /patients/new
  def new
    @patient = Patient.new
  end

  # GET /patients/1/edit
  def edit
  end

  # POST /patients
  def create
    @patient = Patient.new(patient_params)

    if @patient.save
      redirect_to @patient, notice: "Patient was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /patients/1
  def update
    if @patient.update(patient_params)
      redirect_to @patient, notice: "Patient was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /patients/1
  def destroy
    @patient.destroy
    redirect_to patients_path, notice: "Patient was successfully destroyed.", status: :see_other
  end

  private

  def set_patient
    @patient = Patient.find(params[:id])
  end

  def patient_params
    params.require(:patient).permit(:name, :email)
  end

  def require_login
    redirect_to new_session_path, alert: "Please log in" unless session[:user_id]
  end
end
