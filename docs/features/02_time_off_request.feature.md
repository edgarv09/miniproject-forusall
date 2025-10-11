# Feature: Create Time-Off Requests

As an employee
I want to request time off
So that I can plan vacations and personal time

Background:
  Given leave types exist: "vacation", "sick", "unpaid"
  And the leave policy allows negative balance "false"

Scenario: Submit a single-day vacation request
  Given I am authenticated as "ana@acme.io"
  When I create a time-off request of type "vacation" from "2025-11-10" to "2025-11-10" with reason "Trip"
  Then the request status is "pending_approval"
  And the requested days are calculated as 1

Scenario Outline: Validation errors on create
  Given I am authenticated as "ana@acme.io"
  When I create a time-off request of type "<type>" from "<start>" to "<end>" with reason "<reason>"
  Then I should see a validation error "<message>"

  Examples:
    | type     | start       | end         | reason | message                         |
    | vacation | 2025-11-10  | 2025-11-09  | Trip   | end_date_must_be_after_start    |
    | sick     | 2025-11-10  | 2025-11-12  |        | reason_required                 |
    | vacation |             |             | Trip   | dates_required                  |
