class TimeOffTypesController < ApplicationController
  before_action :set_time_off_type, only: %i[ show edit update destroy ]

  # GET /time_off_types or /time_off_types.json
  def index
    @time_off_types = TimeOffType.all
  end

  # GET /time_off_types/1 or /time_off_types/1.json
  def show
  end

  # GET /time_off_types/new
  def new
    @time_off_type = TimeOffType.new
  end

  # GET /time_off_types/1/edit
  def edit
  end

  # POST /time_off_types or /time_off_types.json
  def create
    @time_off_type = TimeOffType.new(time_off_type_params)

    respond_to do |format|
      if @time_off_type.save
        format.html { redirect_to @time_off_type, notice: "Time off type was successfully created." }
        format.json { render :show, status: :created, location: @time_off_type }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @time_off_type.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /time_off_types/1 or /time_off_types/1.json
  def update
    respond_to do |format|
      if @time_off_type.update(time_off_type_params)
        format.html { redirect_to @time_off_type, notice: "Time off type was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @time_off_type }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @time_off_type.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /time_off_types/1 or /time_off_types/1.json
  def destroy
    @time_off_type.destroy!

    respond_to do |format|
      format.html { redirect_to time_off_types_path, notice: "Time off type was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_time_off_type
      @time_off_type = TimeOffType.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def time_off_type_params
      params.expect(time_off_type: [ :key, :name, :paid, :requires_approval ])
    end
end
