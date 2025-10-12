---
## 🛠️ Technical User Stories (IA Tracker)

> This section is maintained by the AI. It tracks progress by story and provides ready-to-run commands. When you say: **“Develop the next scenario”**, I will continue from the first pending item.

### 0. Rails Project Bootstrap (Full + HTML)
- [ ] Create repo and branches `master`/`dev`.
- [ ] `rails new mini_leave --database=postgresql --css=tailwind` (Full Rails, no `--api`).
- [ ] Configure `tailwindcss-rails` and `simple_form`.
- [ ] Add base gems in `Gemfile` and bundle.
- [ ] Initialize RuboCop and Brakeman.

**Suggested commands**
```bash
rails new mini_leave --database=postgresql --css=tailwind
cd mini_leave
echo ".ruby-version" > .ruby-version
bundle add rspec-rails factory_bot_rails shoulda-matchers simplecov rubocop rubocop-rails brakeman
bundle add dotenv-rails pry-byebug lograge rack-attack
bundle add sidekiq redis
bundle add devise cancancan
bundle add rswag-openapi rswag-ui rswag-api
bundle add paper_trail
bundle exec rails g rspec:install
bundle exec rails g simple_form:install
```

### 1. Database Configuration
- [ ] Create local DB and user (PostgreSQL).
- [ ] Enable extensions: `btree_gist` (exclusion constraints), `pgcrypto` (UUID if decided), `citext` (case-insensitive emails optional).
- [ ] Environment variables (`.env`) and `config/database.yml`.

**Commands**
```sql
-- in psql
CREATE EXTENSION IF NOT EXISTS btree_gist;
CREATE EXTENSION IF NOT EXISTS pgcrypto;
-- optional: CREATE EXTENSION IF NOT EXISTS citext;
```
```bash
bin/rails db:create db:migrate
```

### 2. Observability and Logging
- [ ] `lograge` for JSON logs.
- [ ] Configure Sentry (errors) and, if applicable, Papertrail (drain/remote_syslog) for centralized logs.
- [ ] Configure `config/initializers/lograge.rb`.

**Commands**
```bash
bundle add sentry-ruby sentry-rails
```

### 3. Jobs and Queues (Sidekiq)
- [ ] Set ActiveJob adapter to Sidekiq.
- [ ] Configure `config/sidekiq.yml` (queues: default, mailers, webhooks).
- [ ] Mount `Sidekiq::Web` panel under `/sidekiq` (only in dev/admin).

**Code**
```ruby
# config/application.rb
config.active_job.queue_adapter = :sidekiq
```
```ruby
# config/routes.rb
require 'sidekiq/web'
mount Sidekiq::Web => '/sidekiq' if Rails.env.development?
```

### 4. Authentication and Authorization
- [ ] `devise` installed and `User` generated with `role`.
- [ ] `cancancan` with `Ability` and helpers in views.
- [ ] Seed roles (admin, manager, employee).

**Commands**
```bash
bin/rails g devise:install
bin/rails g devise User
bin/rails g migration AddRoleAndRefsToUsers role:string department:references manager:references{to:users}
bin/rails g cancan:ability
```

### 5. Base Modeling (according to `models.md`)
- [ ] `Department`, `TimeOffType`, `TimeOffPolicy`.
- [ ] `TimeOffRequest` with `daterange` and **exclusion constraint**.
- [ ] `Approval`, `LeaveBalance`, `Notification`, `WebhookEndpoint`, `AuditLog`.

**Hints**
```ruby
# migration (fragment)
add_column :time_off_requests, :date_span, :daterange, null: false, generated_always_as: "daterange(start_date, end_date, '[]')"
add_index  :time_off_requests, :date_span, using: :gist
execute <<~SQL
  ALTER TABLE time_off_requests
  ADD CONSTRAINT no_overlap
  EXCLUDE USING gist (
    user_id WITH =,
    date_span WITH &&
  ) WHERE (status IN ('pending_approval','approved'));
SQL
```

### 6. API Contract & Docs
- [ ] RSwag (`/api-docs`) with request/response examples.
- [ ] Schemas for `TimeOffRequest`, `Approval`, authentication.

**Commands**
```bash
bin/rails g rswag:api:install
bin/rails g rswag:ui:install
```

### 7. Notifications
- [ ] ActionMailer for email (dev: letter_opener or Mailcatcher).
- [ ] Signed webhooks (HMAC) with exponential retries (Sidekiq).
- [ ] `Notification` model with `status/attempts`.

### 8. HTML Views (Rails SSR)
- [ ] ERB for CRUD of requests and balances.
- [ ] `simple_form`, reusable partials.
- [ ] Turbo/Stimulus for light interactivity.

### 9. Security
- [ ] `rack-attack` (basic rate limiting).
- [ ] CSRF and security headers; minimal CSP.

### 10. Basic CI/CD
- [ ] GitHub Actions: `lint → test → brakeman`.
- [ ] Bundler cache; coverage report.

**Workflow (example)**
```yaml
name: CI
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: ruby/setup-ruby@v1
        with: { ruby-version: '3.3', bundler-cache: true }
      - run: bundle exec rubocop -D || true
      - run: bundle exec brakeman -q || true
      - run: bin/rails db:prepare
      - run: bundle exec rspec
```

### 11. Seeds and Test Data
- [ ] Seeds for absence types, global policies, demo users (admin/manager/employee) and example requests.
- [ ] Factories (`factory_bot`) and test helpers.

---

### 🔜 Next step (AI)
**Goal:** Execute *Story 0* (Bootstrap) and open initial PR.
If already done, move to *Story 1* (DB + extensions) and create the first migrations according to `docs/stack/models.md`.
