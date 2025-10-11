# Feature: Manager Approval Workflow

As a manager
I want to review and approve/deny requests
So that my team’s time off is controlled

Background:
  Given a manager "boss@acme.io" supervises "ana@acme.io"
  And "ana@acme.io" has a pending "vacation" request from "2025-11-10" to "2025-11-12"

Scenario: Manager approves a request
  Given I am authenticated as "boss@acme.io" with role "manager"
  When I approve the request for "ana@acme.io"
  Then the request status becomes "approved"
  And notifications are sent to "ana@acme.io" and "boss@acme.io"
  And an audit log is stored with action "request.approved"

Scenario: Manager denies a request with comment
  Given I am authenticated as "boss@acme.io" with role "manager"
  When I deny the request for "ana@acme.io" with comment "Team on-call"
  Then the request status becomes "denied"
  And "ana@acme.io" receives a notification with the comment
