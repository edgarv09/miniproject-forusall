# Feature: Authentication and Role-Based Access

As an employee, manager, or admin
I want secure authentication and RBAC
So that I can access only the actions allowed by my role

Background:
  Given the system has roles: "employee", "manager", "admin"
  And an admin exists with email "admin@acme.io" and password "Secret123"

Scenario: User signs up as employee
  Given I am a new user
  When I sign up with name "Ana", email "ana@acme.io", password "Secret123", department "Sales", manager "boss@acme.io"
  Then my account should be created with role "employee"
  And I should receive a verification email

Scenario: Employee logs in successfully
  Given an employee exists with email "ana@acme.io" and password "Secret123"
  When I log in with email "ana@acme.io" and password "Secret123"
  Then I receive a JWT access token
  And my token scopes include "employee"

Scenario: Access control denies forbidden action
  Given I am authenticated as role "employee"
  When I try to approve a time-off request
  Then I should receive "403 Forbidden"
