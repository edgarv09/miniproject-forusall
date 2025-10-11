# Feature: Team Calendar & Conflict Detection

As a manager
I want a calendar view of team time-off
So that I can detect conflicts and keep coverage

Background:
  Given the team members are "ana@acme.io", "ben@acme.io", "zoe@acme.io"
  And existing approved requests:
    | user          | type     | start       | end         |
    | ana@acme.io   | vacation | 2025-11-10  | 2025-11-12  |
    | ben@acme.io   | sick     | 2025-11-11  | 2025-11-11  |

Scenario: Detect overlapping absences
  Given I am authenticated as "boss@acme.io"
  When I open the team calendar for "2025-11"
  Then I should see an overlap warning on "2025-11-11"
  And I should see who is off on that day
