# Feature: API Contract & Documentation

As a client developer
I want a documented API contract
So that I can integrate safely

Scenario: OpenAPI is available
  When I browse "/api/docs"
  Then I can see an OpenAPI/Swagger UI
  And example requests and responses exist for all endpoints

Scenario: Request/response validation
  Given the OpenAPI schema defines required fields for creating requests
  When I submit a payload missing "start_date"
  Then the API responds "422 Unprocessable Entity" with a JSON error body
