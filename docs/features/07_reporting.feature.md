# Feature: Reporting & Export

As an admin
I want period reports and CSV export
So that HR can audit and plan

Background:
  Given requests exist across multiple departments

Scenario: Export monthly report
  Given I am authenticated as role "admin"
  When I request the report for "2025-11"
  Then I receive a CSV file with columns: employee, type, start_date, end_date, status, days

Scenario: Filter by department
  Given I am authenticated as role "admin"
  When I filter reports by department "Sales"
  Then only "Sales" employees appear in the results
