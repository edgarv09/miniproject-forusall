# Feature: Leave Balance, Accrual & Prevent Overspend

As an employee
I want to see my leave balances and accruals
So that I can plan within policy

Background:
  Given the yearly vacation allowance is 15 days
  And the organization accrues monthly 1.25 days
  And negative balance is not allowed

Scenario: Show balances
  Given I am authenticated as "ana@acme.io"
  When I view my leave balances
  Then I see remaining "vacation" days
  And I see year-to-date accruals

Scenario: Prevent request exceeding balance
  Given I am authenticated as "ana@acme.io"
  And my remaining "vacation" balance is 2 days
  When I request "vacation" from "2025-12-01" to "2025-12-05"
  Then I should get "insufficient_balance" error
