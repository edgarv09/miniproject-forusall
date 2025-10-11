# Feature: Employee Profile

As an employee
I want to manage my basic profile
So that my manager and HR have accurate information

Background:
  Given an employee "Ana" with email "ana@acme.io" exists

Scenario: View my profile
  Given I am authenticated as "ana@acme.io"
  When I request my profile
  Then I see name, email, department, and manager

Scenario: Update my department
  Given I am authenticated as "ana@acme.io"
  When I update my department to "Marketing"
  Then my profile reflects department "Marketing"
  And an audit log is created with action "profile.update"
