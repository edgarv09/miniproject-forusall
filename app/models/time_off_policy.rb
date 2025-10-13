class TimeOffPolicy < ApplicationRecord
  belongs_to :time_off_type
  belongs_to :department, optional: true

  enum :accrual_period, { no_accrual: "none", monthly: "monthly", yearly: "yearly" }

  validates :yearly_allowance_days, numericality: { greater_than_or_equal_to: 0 }
  validates :accrual_rate_per_period, numericality: { greater_than_or_equal_to: 0 }
  validates :allow_negative_balance, inclusion: { in: [ true, false ] }
  validate :effective_date_range

  scope :global, -> { where(department: nil) }
  scope :for_department, ->(dept) { where(department: dept) }
  scope :effective_on, ->(date) { where("effective_from <= ? AND (effective_to IS NULL OR effective_to >= ?)", date, date) }

  def global?
    department_id.nil?
  end

  def department_specific?
    !global?
  end

  private

  def effective_date_range
    return unless effective_from && effective_to

    errors.add(:effective_to, "must be after effective_from") if effective_to < effective_from
  end
end
