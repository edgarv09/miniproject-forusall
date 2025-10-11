# 💎 Technological Stack for the Leave Management System

## 🎯 General Objective

The mini-project aims to build a system for tracking employee vacations and absences using **Ruby on Rails**. The project is designed as a Rails monolith with a **JSON API** and **server-rendered HTML views**, as specified in the requirements.
Its purpose is to demonstrate proficiency in **data modeling**, **approval workflows**, **balance calculations**, and **notifications**.
The implementation should be completed within **10–15 hours**, maximizing productivity through generated code and assisted tools.

---

## ⚙️ Backend (Rails)

The core of the application is **Rails 8** in full mode. It follows the traditional **MVC architecture**, with REST controllers exposing **JSON endpoints** and **HTML views**.

- **Authentication:** Implemented with Devise or a simple session-based system.
- **Authorization:** Managed via role-based policies for employees, managers, and administrators.
- **Database:** PostgreSQL with migrations for schema versioning and use of `daterange` types to detect overlapping requests.
- **Validations:** Standard ActiveRecord validations and domain services for business logic.

---

## 🧩 Suggested Models

- **User:** Stores employee data, role, and manager relationship.
- **TimeOffRequest:** Represents a leave request (vacation, sick, personal) with start/end dates, status, and justification.
- **TimeOffType / Department:** Catalogs of absence types and departments.
- **Approval:** Records manager approvals or denials for traceability.

These tables enforce consistency:

- No requests for past or overlapping dates.
- Annual leave limits per type must be validated.

---

## ⚡ Asynchronous Processing & Notifications

- **Sidekiq** as the ActiveJob adapter for background processing.
- Sends status change notifications (approved/denied) via **email or webhooks**.
- Handles periodic recalculations for accrued leave days.
- **Redis** serves as the job queue store.
- **ActionMailer** handles emails with retry and backoff for failed jobs.

---

## 🎨 Frontend (HTML Views)

A traditional **Rails view-based interface** using ERB or HAML templates.
No frontend framework (React/Vue) will be used, as per the requirement of a “simple HTML interface rendered by Rails.”

- **Styling:** TailwindCSS or Bootstrap for tables and forms.
- **Forms:** `form_with` and reusable partials for UI consistency.
- **Interactivity:** Turbo Drive and Stimulus for partial page updates without full reloads.

---

## 🗄️ Persistence & Data

- **PostgreSQL** relational schema with indexes on date and foreign key fields for fast queries.
- Initial seeds to include absence types, departments, and sample users.
- **Exports:** CSV generation via `ActiveRecord::Relation#to_csv` or FasterCSV gem.

---

## 🔐 Security & Authorization

- Full authentication and authorization coverage on all endpoints and views.
- **Devise** for authentication (signup, login, password recovery).
- **Pundit** or **ActionPolicy** for role-based access control:
  - Employees manage their own requests.
  - Managers review subordinate requests.
  - Admins have full access.
- **CSRF tokens** on forms and **rack-attack** for rate limiting and abuse prevention.

---

## 🧪 Testing & Code Quality

Automated testing with **RSpec**:

- **Model tests:** Business logic, date validation, balance calculations.
- **Request tests:** API endpoints.
- **System tests:** UI flows with Capybara.
- **Coverage:** SimpleCov.
- **Static analysis:** RuboCop and Brakeman for code quality and security.

E2E scenarios can be added if time allows.

---

## 🚀 Infrastructure & Deployment

- Fast deployment via **Heroku**, **Render**, or **Fly.io** (monolith-friendly).
- Environment variables manage PostgreSQL and Redis configuration.
- Migrations and seeds executed per deployment.
- **Docker Compose** for local dev setup (web, DB, Redis).
- **GitHub Actions CI/CD** with stages: lint → test → deploy.

---

## 🧭 Observability & Maintenance

- **Structured logging** with Lograge.
- **Error tracking:** Sentry.
- **Performance monitoring:** Skylight or New Relic.
- Define SLAs such as `p95 < 300 ms` response time to detect performance bottlenecks.

---

## ✅ Conclusion

The proposed stack meets all initial project requirements:

- **Rails monolith** with **JSON API** and **server-rendered HTML**.
- Robust **authentication and authorization**.
- **PostgreSQL** for complex business logic.
- **Asynchronous notifications** with Sidekiq and Redis.

This setup ensures **agile development**, an **accessible UI**, and **simple deployment**, while allowing for future scalability as the system evolves.
