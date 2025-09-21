class AvailabilitiesController < ApplicationController
  before_action :set_practitioner

  def new
    @availability = @practitioner.availabilities.new
  end

  def create
    @availability = @practitioner.availabilities.new(availability_params)
    if @availability.save
      redirect_to practitioner_path(@practitioner), notice: "Availability added!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def set_practitioner
    @practitioner = Practitioner.find(params[:practitioner_id])
  end

  def availability_params
    params.require(:availability).permit(:start_time, :end_time)
  end
end
