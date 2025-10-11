# Feature: Notifications

As a user
I want notifications for important events
So that I stay informed

Background:
  Given notification channels: "email" and "webhook" exist

Scenario: Notify on status change
  Given a request by "ana@acme.io" is "pending_approval"
  When its status changes to "approved"
  Then an email is sent to "ana@acme.io" with subject "Time-off approved"

Scenario: Webhook delivery with retry
  Given a webhook is configured for approvals
  When the webhook endpoint returns "500"
  Then the system retries with exponential backoff up to 3 times
