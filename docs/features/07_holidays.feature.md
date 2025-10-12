# Feature: Import public holidays from Nager.Date API with fallback to local gem

  As a system
  I want to automatically import and update public holidays for supported countries
  So that absence requests and business day calculations remain accurate without manual updates.

  Background:
    Given the system supports multiple countries for employees
    And there is a "Holiday" model storing dates, names, and country codes

  Scenario: Import holidays for the current year from Nager.Date API
    Given there is Internet connectivity
    When the scheduled job "HolidayImporter" runs for the country "CO"
    Then it should call "<https://date.nager.at/api/v3/PublicHolidays/><current_year>/CO"
    And store or update each returned date and name in the "holidays" table
    And mark all imported holidays with "country_code: CO"
    And log the import summary in the system logs

  Scenario: API unavailable or request fails
    Given there is no response or an error from Nager.Date API
    When the scheduled job "HolidayImporter" runs
    Then the system should use the Ruby gem "holidays" to fetch holidays for the same year and country
    And insert or update those entries in the "holidays" table
    And mark them with "source: local_fallback"

  Scenario: Validate holiday data correctness
    Given there are existing holiday entries in the database
    When a new import runs
    Then duplicates (same date + country_code) must not be created
    And outdated entries should be updated if the name has changed

  Scenario: Manual invocation by admin
    Given an admin user with the "admin" role
    When they visit the admin panel or trigger the "Import Holidays" action
    Then the system should execute the same logic as the scheduled importer
    And show a success or failure message with the number of holidays imported

  Scenario: Use imported holidays in working day calculations
    Given a user requests time off
    When the system calculates the total business days between two dates
    Then holidays from the "holidays" table must be excluded
