class TimeOffRequest < ApplicationRecord
  belongs_to :user
  belongs_to :time_off_type
  belongs_to :manager, class_name: "User", optional: true
  has_many :approvals, dependent: :destroy
  has_many :notifications, dependent: :nullify

  enum :status, { draft: "draft", pending_approval: "pending_approval", approved: "approved", denied: "denied", canceled: "canceled" }

  validates :start_date, :end_date, presence: true
  validates :days, numericality: { greater_than: 0 }
  validates :reason, presence: true, if: -> { time_off_type&.requires_approval? }
  validate :start_before_end
  validate :not_in_past
  validate :respect_balance, if: -> { approved? || pending_approval? }
  validate :no_overlapping_requests, if: -> { approved? || pending_approval? }

  scope :for_user, ->(user) { where(user: user) }
  scope :pending, -> { where(status: [ "pending_approval", "draft" ]) }
  scope :approved, -> { where(status: "approved") }
  scope :in_date_range, ->(start_date, end_date) { where("start_date <= ? AND end_date >= ?", end_date, start_date) }

  before_save :calculate_days
  before_save :update_date_span

  def calculate_days
    return unless start_date && end_date

    # Simple calculation - in production, you'd use business days
    self.days = (end_date - start_date + 1).to_f
  end

  def update_date_span
    return unless start_date && end_date

    self.date_span = "#{start_date},#{end_date}"
  end

  def overlapping_requests
    return TimeOffRequest.none unless user_id && start_date && end_date

    TimeOffRequest.where(user_id: user_id)
                  .where(status: [ "approved", "pending_approval" ])
                  .where.not(id: id)
                  .where("date_span && ?", date_span)
  end

  def can_be_canceled?
    approved? && start_date > Date.current
  end

  def business_days
    # This would use the business_time gem in production
    calculate_days
  end

  private

  def start_before_end
    return unless start_date && end_date

    errors.add(:end_date, "must be after start_date") if end_date < start_date
  end

  def not_in_past
    return unless start_date

    errors.add(:start_date, "cannot be in the past") if start_date < Date.current
  end

  def respect_balance
    # This would check against LeaveBalance in production
    # For now, just a placeholder
  end

  def no_overlapping_requests
    return unless overlapping_requests.exists?

    errors.add(:base, "Overlapping time off request already exists")
  end
end
