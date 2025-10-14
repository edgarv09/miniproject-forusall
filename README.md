# MiniProject ForUsAll

A Rails-based Employee Leave Management System with role-based access, approval workflows, and modern admin panel (Avo).
**Status:** Boilerplate / In Development

---

## 🚀 Project Overview

This project tracks employee absences (vacations, sick leave, etc.) with approval flows for managers and admins.
It features:

- **Authentication:** Devise
- **Authorization:** Pundit or CanCanCan, with roles: employee, manager, admin
- **Admin Panel:** [Avo](https://avohq.io/) for managing users, departments, requests, and more
- **Background Jobs:** Sidekiq + Redis
- **UI:** TailwindCSS, Simple Form, Turbo/Stimulus
- **API & HTML:** JSON endpoints and server-rendered HTML

See [docs/project-description.md](docs/project-description.md) and [docs/features/](docs/features/) for full requirements and user stories.

---

## 🛠️ Requirements

- Ruby (see `.ruby-version` or `Gemfile`)
- Bundler
- Docker & Docker Compose (recommended for consistency)
- PostgreSQL, Redis (if running locally)

---

## ⚡ Quick Setup (with Docker)

1. **Copy environment variables:**

   ```bash
   cp env.example .env.development
   # Or adapt as needed
   ```

2. **Start all services (app, Postgres, Redis, etc.):**

   ```bash
   ./docker-dev.sh start
   ```

3. **(Optional) Install dependencies locally:**

   ```bash
   bundle install
   ```

4. **Prepare the database and seed data:**

   ```bash
   rails db:create db:migrate
   rails db:seed
   ```

   > If using Docker, run these inside the container (see `./docker-dev.sh` helpers).

---

## ▶️ Running the Application

**Locally (without Docker):**

```bash
rails s
```

**With Docker:**

```bash
./docker-dev.sh web
```

Access the app at [http://localhost:3000](http://localhost:3000)

---

## 🧪 Running Tests

**RSpec (locally):**

```bash
bundle exec rspec
```

**Inside Docker:**

```bash
./docker-dev.sh test
```

---

## 🗂️ Project Structure

- `app/` — Rails code (controllers, models, views)
- `config/` — Application configuration
- `db/` — Migrations and seeds
- `spec/` — RSpec tests
- `docker/` and `docker-compose.yml` — Docker setup for dev/prod/CI
- `docs/` — Features, requirements, and technical documentation

---

## 🛠️ Useful Commands

- **Rails console (inside container):**

  ```bash
  ./docker-dev.sh console
  ```

- **View logs:**

  ```bash
  ./docker-dev.sh logs
  ```

- **Reset DB:**

  ```bash
  ./docker-dev.sh db:reset
  ```

---

## 👥 Contributing

- Branch from `master` or the designated integration branch.
- Follow commit format and AI metadata ([see docs/progress tracking/00_ai_how_to_evaluate.md](docs/progress%20tracking/00_ai_how_to_evaluate.md)).
- Add specs for new features; use factories and seeds for test data.
- See [CONTRIBUTING.md](CONTRIBUTING.md) (if available) for workflow details.

---

## 📚 Documentation & Next Steps

- **Features:** [docs/features/](docs/features/)
- **Stack:** [docs/stack/](docs/stack/)
- **Project Description:** [docs/project-description.md](docs/project-description.md)
- **API Docs:** (planned) OpenAPI/Swagger

**Next Steps:**

- Complete role and permission management
- Add OpenAPI documentation for public endpoints
- Integrate Sidekiq for background jobs

---

## 🏷️ Badges & Extras

Want badges (build/tests/coverage), an English README, or a detailed `CONTRIBUTING.md`?
Open an issue or PR!

---

**Test credentials (see seeds):**

- Admin:    <admin@acme.io> / Secret123
- Manager:  <manager@acme.io> / Secret123
- Employee: <employee@acme.io> / Secret123
