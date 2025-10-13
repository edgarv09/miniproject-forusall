class TimeOffPoliciesController < ApplicationController
  before_action :set_time_off_policy, only: %i[ show edit update destroy ]

  # GET /time_off_policies or /time_off_policies.json
  def index
    @time_off_policies = TimeOffPolicy.all
  end

  # GET /time_off_policies/1 or /time_off_policies/1.json
  def show
  end

  # GET /time_off_policies/new
  def new
    @time_off_policy = TimeOffPolicy.new
  end

  # GET /time_off_policies/1/edit
  def edit
  end

  # POST /time_off_policies or /time_off_policies.json
  def create
    @time_off_policy = TimeOffPolicy.new(time_off_policy_params)

    respond_to do |format|
      if @time_off_policy.save
        format.html { redirect_to @time_off_policy, notice: "Time off policy was successfully created." }
        format.json { render :show, status: :created, location: @time_off_policy }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @time_off_policy.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /time_off_policies/1 or /time_off_policies/1.json
  def update
    respond_to do |format|
      if @time_off_policy.update(time_off_policy_params)
        format.html { redirect_to @time_off_policy, notice: "Time off policy was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @time_off_policy }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @time_off_policy.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /time_off_policies/1 or /time_off_policies/1.json
  def destroy
    @time_off_policy.destroy!

    respond_to do |format|
      format.html { redirect_to time_off_policies_path, notice: "Time off policy was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_time_off_policy
      @time_off_policy = TimeOffPolicy.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def time_off_policy_params
      params.expect(time_off_policy: [ :time_off_type_id, :department_id, :yearly_allowance_days, :accrual_period, :accrual_rate_per_period, :allow_negative_balance, :effective_from, :effective_to ])
    end
end
