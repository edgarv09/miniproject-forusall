class TimeOffType < ApplicationRecord
  has_many :time_off_requests, dependent: :restrict_with_error
  has_many :leave_balances, dependent: :destroy
  has_many :time_off_policies, dependent: :destroy

  validates :key, presence: true, uniqueness: true
  validates :name, presence: true
  validates :paid, inclusion: { in: [ true, false ] }
  validates :requires_approval, inclusion: { in: [ true, false ] }

  scope :paid, -> { where(paid: true) }
  scope :unpaid, -> { where(paid: false) }
  scope :requiring_approval, -> { where(requires_approval: true) }
end
