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

Development Dependencies

This section lists the development and test tooling we recommend. Versions are intentionally omitted here — pin concrete versions in the Gemfile/Gemfile.lock. The intent is to document categories of tools and the specific libraries the team should consider including: security scanners, linters, documentation tools, debugging helpers, test frameworks and drivers, CI reporters, and profiling utilities.

group :development do
- better_errors
- web-console
- brakeman
- bundler-audit
- erb_lint
- solargraph
- solargraph-rails
- memory_profiler
- derailed_benchmarks
- guard
- guard-rspec
- i18n-tasks
- listen
- yard
- yard-activerecord
- yard-activesupport-concern
end

group :development, :test do
- dotenv-rails
- pry
- pry-rails
- rubocop
- rubocop-rails
- rubocop-rspec
- rubocop-performance
- rspec-rails
- capybara
- rswag-specs
- faker
- debug
- bullet
- knapsack_pro
- sassc-rails
end

group :test do
- rspec-retry
- factory_bot_rails
- shoulda-matchers
- simplecov
- webmock
- vcr
- timecop
- cuprite
- fakeredis
- rspec_junit_formatter
- ruby-prof
- test-prof
- stackprof
- stripe-ruby-mock
- with_model
- zonebie
end

⸻

📘 Final Summary
 • Framework: Rails (8.x)
 • Ruby 3.4.6
 • Database: PostgreSQL
 • Background processing: Sidekiq + Redis + sidekiq-cron + sidekiq-unique-jobs
 • CSS/UI: TailwindCSS + Turbo/Stimulus
 • Auth: Devise + Pundit + rolify
 • Testing: RSpec + Capybara
 • Deployment: Render / Fly.io / Heroku
 • Security: Rack-Attack + CSP + Devise secure config
