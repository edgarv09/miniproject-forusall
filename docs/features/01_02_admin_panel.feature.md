# Feature: Administrative Panel for Managing Users, Departments, and Time Off Requests with Avo

  As an administrator
  I want to manage system entities (users, departments, time-off types, and requests)
  through a modern, secure, and responsive admin panel
  So that I can configure, audit, and maintain the platform efficiently.

  Background:
    Given the application uses Devise for authentication
    And roles are managed by CanCanCan or Pundit
    And Avo is installed and configured as the admin interface

  Scenario: Access the Avo admin panel
    Given I am logged in as an admin user
    When I visit the "/avo" path
    Then I should see the Avo dashboard with navigation for Users, Departments, and TimeOffRequests

  Scenario: Manage users and roles
    Given the Avo resource "User" exists
    When I open the Users section
    Then I should be able to:
      | Action | Description |
      | Create | Add a new user with name, email, and assigned role |
      | Read   | View user details including department and manager |
      | Update | Edit user information and role |
      | Delete | Remove a user if not linked to requests |

  Scenario: Manage departments
    Given the Avo resource "Department" exists
    When I open the Departments section
    Then I should be able to create, edit, or delete departments
    And each department may have one or more assigned users

  Scenario: Manage time-off requests
    Given the Avo resource "TimeOffRequest" exists
    When I open the TimeOffRequests section
    Then I should see a list of requests with their status
    And I should be able to approve or reject them directly from the panel
    And I should see filters for "Pending", "Approved", and "Rejected" requests

  Scenario: Manage time-off types and policies
    Given the Avo resources "TimeOffType" and "TimeOffPolicy" exist
    When I navigate to each section
    Then I can define available leave types and company policies
    And link them to departments or specific roles

  Scenario: Dashboard and analytics
    Given Avo is configured with a dashboard
    When I access the admin home page
    Then I should see key metrics such as:
      | Metric | Example |
      | Total users | 120 |
      | Pending requests | 8 |
      | Approved requests (current month) | 45 |
      | Upcoming holidays | 3 |

  Scenario: Authorization and access control
    Given the admin panel is protected
    When a non-admin user tries to visit "/avo"
    Then they should be redirected to the main app with an error message "Not authorized."

  Scenario: Auditing and logging
    Given Avo supports custom actions and event hooks
    When an admin updates a user or request
    Then an entry should be stored in the "AuditLog" model
    And the change should be visible in the admin activity feed

  Scenario: Visual integration with Tailwind
    Given Avo is built with Tailwind
    When I load the admin interface
    Then the layout should be visually consistent with the application's design system
