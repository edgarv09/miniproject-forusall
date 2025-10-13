class Approval < ApplicationRecord
  belongs_to :time_off_request
  belongs_to :actor, class_name: "User"

  enum :action, { submit: "submit", approve: "approve", deny: "deny", cancel: "cancel" }

  validates :action, presence: true
  validates :comment, presence: true, if: -> { deny? || cancel? }

  scope :recent, -> { order(created_at: :desc) }
  scope :by_action, ->(action) { where(action: action) }
end
