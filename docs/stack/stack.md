# 💎 Stack

🧩 Core
 • Ruby on Rails 7.x (Full) – classic mode with controllers, views, and models.
 • PostgreSQL – primary relational database.
 • Redis – caching and background job management.
 • Sidekiq – asynchronous job processing (notifications, retries, reports).

🧑‍💻 Backend / Server-side
 • Authentication: Devise with CanCan.
 • Authorization: CanCan.
 • Testing: RSpec, FactoryBot, Shoulda, Capybara (for integration tests).
 • Seeds: sample data for roles and permission policies.
 • Mailer: ActionMailer (emails for employees and managers).

🧭 Frontend (SSR)
 • HTML + ERB (reusable partials).
 • Turbo & Stimulus – lightweight interactivity without a full JS SPA.
 • CSS: TailwindCSS (via rails new --css=tailwind).
 • Icons: Heroicons or FontAwesome.
 • Forms: simple_form + dynamic validations with Stimulus.
 • Calendar: FullCalendar or TUI Calendar integrated via CDN.

⚙️ Infrastructure
 • Docker Compose for local development: web, Postgres, Redis.
 • Deployment: Render / Fly.io / Heroku (fast and monolith-friendly).
 • Logging: Rails logs in JSON + Lograge.
 • Monitoring: Sentry (errors), Skylight or New Relic (performance).

🔒 Security
 • CSRF protection, rate limiting (rack-attack), CSP, input sanitization.
 • Unique request tokens (to prevent double submissions).

🧪 QA / CI
 • GitHub Actions or CircleCI pipelines: lint → test → deploy.
 • Coverage: SimpleCov. Security audit: Brakeman.

⸻

📘 Final Summary
 • Framework: Rails (8.x)
 • Ruby 3.4.6
 • Database: PostgreSQL
 • Background processing: Sidekiq + Redis
 • CSS/UI: TailwindCSS + Turbo/Stimulus
 • Auth: Devise + Pundit
 • Testing: RSpec + Capybara
 • Deployment: Render / Fly.io / Heroku
 • Security: Rack-Attack + CSP + Devise secure config
