# Ruby Engineer Mini Project: Employee Time-Off Tracking System

## Overview

Build a Rails API-based employee time-off tracking system with a simple frontend. This project should take **10–15 hours** and demonstrates key Rails skills while also showing how you can effectively use **AI-assisted deterministic code generation tools (e.g., Cursor, Copilot, Claude code)** to accelerate development and maintain code quality.

The project is intentionally left **a little open-ended**: you can choose the exact approach for certain features, giving you space to be creative while still hitting the core requirements.

---

## Project Requirements

### Core Features

1. **Employee Management**
   - Employees can register/login
   - Basic profile (name, email, department, manager)
   - Role-based access (Employee, Manager, Admin)

2. **Time-Off Requests**
   - Submit time-off requests (vacation, sick leave, personal)
   - Specify date ranges and reason
   - Track request status (pending, approved, denied)
   - View request history

3. **Approval Workflow**
   - Managers approve/deny requests for direct reports
   - Admins manage all requests
   - Email notifications for status changes (mock or background job based)

4. **API & Frontend**
   - JSON:API compliant REST endpoints
   - Simple HTML interface using Rails views (no React/Vue required)
   - Basic styling with CSS/Bootstrap

---

## Technical Requirements

#### Backend (Rails 8+)

- **Authentication**: Devise or a simple session-based auth
- **Authorization**: Role-based permissions
- **Database**: PostgreSQL with migrations
- **API Design**: RESTful JSON endpoints
- **Testing**: RSpec with coverage for core logic
- **Background Jobs**: Sidekiq/ActiveJob for notifications
- **Data Validation**: Rails validations + business rules

> **AI-Assistance Angle**:
>
> - Use AI tools to generate deterministic boilerplate (models, migrations, controllers, specs).
> - Lean on AI for test scaffolding, seed data generation, and repetitive CRUD endpoints.
> - Focus your manual effort on the “hard parts”: business logic, workflow correctness, and edge cases.

---

#### Suggested Database Schema

```ruby
# Suggested models (flexible — design your own if you prefer):
- User (employee info, role, manager relationships)
- TimeOffRequest (dates, type, status, reason)
- Department
- TimeOffType (vacation, sick, personal)
- Approval (audit trail)


# Example Business Logic
- Employees cannot request time off in the past
- Overlapping requests should be flagged
- Annual vacation day limits per employee
- Approval rules may vary based on request duration
- Manager hierarchy validation

---

# Deliverables
## Rails Application
- Functional app with migrations & seed data
- AI-assisted boilerplate clearly committed in code history *(optional but encouraged)*
## API Documentation
- Swagger/OpenAPI spec or Markdown docs with examples
## Tests
- Model tests for validations/business rules
- Request tests for endpoints
- AI-assisted test generation encouraged
## README
- Setup instructions
- Where AI-assisted coding was most useful
- Trade-offs due to time constraints
- Future improvements
