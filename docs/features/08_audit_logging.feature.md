# Feature: Audit Logging

As an admin
I want immutable audit logs
So that I can trace critical actions

Scenario: Audit on approval
  Given I am authenticated as "boss@acme.io"
  And I approve a request for "ana@acme.io"
  Then an audit record is created with actor "boss@acme.io", entity "request", action "approve", and timestamp

Scenario: Tamper resistance
  Given I am authenticated as "admin@acme.io"
  When I query the audit log
  Then I cannot edit or delete audit entries via the API
