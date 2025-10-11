# Feature: Security & Compliance

As the platform
I must enforce data protection and least privilege
So that employee data remains secure

Scenario: Token required
  When I call the API without a token
  Then I receive "401 Unauthorized"

Scenario: Scope-based authorization
  Given I am authenticated with scope "employee.read"
  When I try to fetch another user's request
  Then I receive "403 Forbidden"

Scenario: PII redaction in logs
  When the system logs API requests
  Then the logs must not include raw tokens, passwords, or emails by default
