class WebhookEndpoint < ApplicationRecord
  has_many :notifications, dependent: :nullify

  validates :name, presence: true
  validates :url, presence: true, format: { with: URI::DEFAULT_PARSER.make_regexp(%w[http https]) }
  validates :secret, presence: true, length: { minimum: 16 }
  validates :active, inclusion: { in: [ true, false ] }

  scope :active, -> { where(active: true) }

  def send_notification!(notification)
    # This would implement actual webhook sending logic
    # For now, just mark as sent
    notification.mark_as_sent!
  end
end
