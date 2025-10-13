class LeaveBalance < ApplicationRecord
  belongs_to :user
  belongs_to :time_off_type

  validates :period_start, :period_end, presence: true
  validates :opening_balance, :accrued, :used, :remaining,
            numericality: { greater_than_or_equal_to: 0 }
  validate :period_validity

  scope :current_period, -> { where("period_start <= ? AND period_end >= ?", Date.current, Date.current) }
  scope :for_user, ->(user) { where(user: user) }
  scope :for_type, ->(type) { where(time_off_type: type) }

  def update_remaining!
    self.remaining = opening_balance + accrued - used
    save!
  end

  def can_use_days?(days)
    remaining >= days
  end

  def use_days!(days)
    return false unless can_use_days?(days)

    self.used += days
    update_remaining!
    true
  end

  def add_accrual!(days)
    self.accrued += days
    update_remaining!
  end

  private

  def period_validity
    return unless period_start && period_end

    errors.add(:period_end, "must be after period_start") if period_end < period_start
  end
end
