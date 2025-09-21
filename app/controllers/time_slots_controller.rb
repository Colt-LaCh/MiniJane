class TimeSlotsController < ApplicationController
  before_action :set_time_slot, only: %i[ show edit update destroy ]
  before_action :set_practitioner

  # GET /time_slots
  def index
    @time_slots = @practitioner.time_slots
  end

  # GET /time_slots/1
  def show
  end

  # GET /time_slots/new
  def new
    @time_slot = @practitioner.time_slots.new
  end

  # GET /time_slots/1/edit
  def edit
  end

  # POST /time_slots
  def create
    @time_slot = @practitioner.time_slots.new(time_slot_params)

    if @time_slot.save
      redirect_to practitioner_path(@practitioner), notice: "Time slot was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /time_slots/1
  def update
    if @time_slot.update(time_slot_params)
      redirect_to practitioner_path(@practitioner), notice: "Time slot was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /time_slots/1
  def destroy
    @time_slot.destroy
    redirect_to practitioner_path(@practitioner), notice: "Time slot was successfully destroyed."
  end

  private

  def set_time_slot
    @time_slot = TimeSlot.find(params[:id])
  end

  def set_practitioner
    @practitioner = current_user.practitioner
  end

  def time_slot_params
    params.require(:time_slot).permit(:day_of_week, :start_time, :end_time)
  end
end
