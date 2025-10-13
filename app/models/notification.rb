class Notification < ApplicationRecord
  belongs_to :user, optional: true
  belongs_to :time_off_request, optional: true
  belongs_to :webhook_endpoint, optional: true

  enum :channel, { email: "email", webhook: "webhook" }
  enum :status, { queued: "queued", sent: "sent", failed: "failed" }

  validates :channel, :event_type, :status, presence: true
  validates :attempts, numericality: { greater_than_or_equal_to: 0 }

  scope :pending, -> { where(status: [ "queued", "failed" ]) }
  scope :sent, -> { where(status: "sent") }
  scope :failed, -> { where(status: "failed") }
  scope :by_event, ->(event) { where(event_type: event) }
  scope :recent, -> { order(created_at: :desc) }

  def mark_as_sent!
    update!(status: "sent", last_error: nil)
  end

  def mark_as_failed!(error_message)
    update!(status: "failed", last_error: error_message, attempts: attempts + 1)
  end

  def can_retry?
    failed? && attempts < 3
  end

  def retry!
    return false unless can_retry?

    update!(status: "queued", attempts: attempts + 1)
    true
  end
end
