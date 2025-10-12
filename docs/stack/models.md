# 📦 Data Models and Relationships — Mini Project (Rails Full + HTML)

This document defines the **domain model** and its **relationships** for the absence tracking system. It is optimized for a Rails monolith with PostgreSQL, Sidekiq, and HTML views rendered by Rails.

> Goals: domain clarity, data consistency, efficient queries (overlaps), and a solid foundation for testing, reporting, and auditing.

---

## 🗺️ Overview (Conceptual ERD)

```
Department 1───* User (*manager_id → User)
User 1───* TimeOffRequest (*manager_id → User)
User 1───* LeaveBalance
TimeOffType 1───* TimeOffRequest
TimeOffType 1───* LeaveBalance
TimeOffPolicy (*Department or Global) 1───* TimeOffType (coverage)
TimeOffRequest 1───* Approval
User 1───* Approval (actor)
Notification (*User) ──(event on)── TimeOffRequest
WebhookEndpoint 1───* Notification
User 1───* AuditLog (actor)
Holiday (*Calendar) → used for business days calculation (no direct FK)
```

---

## 🧩 Models and columns

> Suggested types in PostgreSQL. Adjust lengths according to your conventions.

### `departments`

- `id` (PK)
- `name` (string, **unique**)
- `code` (string, unique, optional)
- `created_at`, `updated_at`

### `users`

- `id` (PK)
- `name` (string, null: false)
- `email` (string, **unique**, null: false)
- `role` (enum/string): `employee`, `manager`, `admin` (index)
- `department_id` (FK → departments, index, null: true)
- `manager_id` (FK → users, index, null: true) — direct hierarchy
- `hired_on` (date, optional)
- `active` (boolean, default: true)
- `time_zone` (string, default: "America/Bogota")
- Auth (if using Devise): `encrypted_password`, `reset_password_token`, etc.
- `created_at`, `updated_at`

### `time_off_types`

- `id` (PK)
- `key` (string, **unique**): `vacation`, `sick`, `unpaid`, etc.
- `name` (string)
- `paid` (boolean, default: true)
- `requires_approval` (boolean, default: true)
- `created_at`, `updated_at`

### `time_off_policies`
>
> Policy by type and (optional) by department. If no department_id, the policy is **global**.

- `id` (PK)
- `time_off_type_id` (FK → time_off_types, index, **not null**)
- `department_id` (FK → departments, index, null: true)
- `yearly_allowance_days` (decimal(5,2), default: 0.0)
- `accrual_period` (enum/string): `none`, `monthly`, `yearly`
- `accrual_rate_per_period` (decimal(5,2), default: 0.0)
- `allow_negative_balance` (boolean, default: false)
- `effective_from` (date, null: true)
- `effective_to` (date, null: true)
- `created_at`, `updated_at`

### `leave_balances`
>
> Consolidated balance per user/type and period (useful for reporting and quick validation).

- `id` (PK)
- `user_id` (FK → users, index)
- `time_off_type_id` (FK → time_off_types, index)
- `period_start` (date), `period_end` (date)
- `opening_balance` (decimal(6,2), default: 0)
- `accrued` (decimal(6,2), default: 0)
- `used` (decimal(6,2), default: 0)
- `remaining` (decimal(6,2), default: 0)
- `created_at`, `updated_at`

**Suggested unique index:** `(user_id, time_off_type_id, period_start, period_end)`

### `time_off_requests`
>
> Core of the domain. Uses `daterange` for efficient overlaps.

- `id` (PK)
- `user_id` (FK → users, index, **not null**)
- `time_off_type_id` (FK → time_off_types, index, **not null**)
- `status` (enum/string): `draft`, `pending_approval`, `approved`, `denied`, `canceled` (index)
- `start_date` (date, **not null**)
- `end_date` (date, **not null**)
- `days` (decimal(5,2), calculated with business days/holidays)
- `reason` (text, optional)
- `manager_id` (FK → users, index, null: true) — responsible for decision
- `approved_at` (datetime, null: true)
- `denied_at` (datetime, null: true)
- `decision_comment` (text, null: true)
- `policy_snapshot` (jsonb, immutable copy of applied rules)
- `date_span` (`daterange` generated: `[start_date, end_date]`)
- `created_at`, `updated_at`

**Key constraints:**

- `CHECK (start_date <= end_date)`
- **Overlap exclusion (applied for `approved` and optionally `pending_approval` statuses of the same user):**
  - `EXCLUDE USING gist (user_id WITH =, date_span WITH &&) WHERE (status IN ('pending_approval','approved'))`

### `approvals`
>
> Decision history (auditable).

- `id` (PK)
- `time_off_request_id` (FK → time_off_requests, index, **not null**)
- `actor_id` (FK → users, index, **not null**) — manager/admin who decides
- `action` (enum/string): `submit`, `approve`, `deny`, `cancel`
- `comment` (text, null: true)
- `created_at`

### `notifications`
>
> Technical record of deliveries.

- `id` (PK)
- `user_id` (FK → users, null: true) — recipient (email)
- `time_off_request_id` (FK → time_off_requests, null: true)
- `webhook_endpoint_id` (FK → webhook_endpoints, null: true)
- `channel` (enum/string): `email`, `webhook`
- `event_type` (string): `request_approved`, `request_denied`, etc. (index)
- `payload` (jsonb)
- `status` (enum/string): `queued`, `sent`, `failed` (index)
- `attempts` (integer, default: 0)
- `last_error` (text, null: true)
- `created_at`, `updated_at`

### `webhook_endpoints`

- `id` (PK)
- `name` (string)
- `url` (string)
- `secret` (string)
- `active` (boolean, default: true)
- `created_at`, `updated_at`

### `audit_logs`
>
> Immutable (append-only).

- `id` (PK)
- `actor_id` (FK → users, index, null: true)
- `entity_type` (string), `entity_id` (bigint, composite index)
- `action` (string) — `request.approved`, `profile.update`, etc.
- `metadata` (jsonb) — diffs, IP, user-agent
- `created_at` (no `updated_at`)
- **Rule:** no `UPDATE`/`DELETE` (triggered by trigger)

### `holidays`
>
> Source for business days calculation.

- `id` (PK)
- `date` (date, index)
- `name` (string)
- `country_code` (string, default: "CO")
- `region` (string, null: true)
- `created_at`, `updated_at`

---

## 🔗 Relationships (Rails)

```ruby
# app/models/department.rb
class Department < ApplicationRecord
  has_many :users, dependent: :nullify
  validates :name, presence: true, uniqueness: true
end

# app/models/user.rb
class User < ApplicationRecord
  belongs_to :department, optional: true
  belongs_to :manager, class_name: "User", optional: true

  has_many :direct_reports, class_name: "User", foreign_key: :manager_id, dependent: :nullify
  has_many :time_off_requests, dependent: :destroy
  has_many :leave_balances, dependent: :destroy
  has_many :approvals, foreign_key: :actor_id, dependent: :nullify
  has_many :audit_logs, foreign_key: :actor_id, dependent: :nullify

  enum :role, { employee: "employee", manager: "manager", admin: "admin" }
  validates :email, presence: true, uniqueness: true
end

# app/models/time_off_type.rb
class TimeOffType < ApplicationRecord
  has_many :time_off_requests, dependent: :restrict_with_error
  has_many :leave_balances, dependent: :destroy
  has_many :time_off_policies, dependent: :destroy

  validates :key, presence: true, uniqueness: true
end

# app/models/time_off_policy.rb
class TimeOffPolicy < ApplicationRecord
  belongs_to :time_off_type
  belongs_to :department, optional: true

  enum :accrual_period, { none: "none", monthly: "monthly", yearly: "yearly" }
  validates :yearly_allowance_days, numericality: { greater_than_or_equal_to: 0 }
end

# app/models/leave_balance.rb
class LeaveBalance < ApplicationRecord
  belongs_to :user
  belongs_to :time_off_type

  validates :period_start, :period_end, presence: true
  validates :remaining, numericality: { greater_than_or_equal_to: 0 }, unless: -> { policy&.allow_negative_balance }
end

# app/models/time_off_request.rb
class TimeOffRequest < ApplicationRecord
  belongs_to :user
  belongs_to :time_off_type
  belongs_to :manager, class_name: "User", optional: true
  has_many :approvals, dependent: :destroy
  has_many :notifications, dependent: :nullify

  enum :status, { draft: "draft", pending_approval: "pending_approval", approved: "approved", denied: "denied", canceled: "canceled" }

  validates :start_date, :end_date, presence: true
  validate :start_before_end
  validate :respect_balance, if: -> { approved? || pending_approval? }

  scope :for_user, ->(uid) { where(user_id: uid) }

  def start_before_end
    errors.add(:end_date, "must be after start_date") if start_date && end_date && end_date < start_date
  end

  def respect_balance
    # Implement balance check using LeaveBalance and TimeOffPolicy (service)
  end
end

# app/models/approval.rb
class Approval < ApplicationRecord
  belongs_to :time_off_request
  belongs_to :actor, class_name: "User"

  enum :action, { submit: "submit", approve: "approve", deny: "deny", cancel: "cancel" }
end

# app/models/notification.rb
class Notification < ApplicationRecord
  belongs_to :user, optional: true
  belongs_to :time_off_request, optional: true
  belongs_to :webhook_endpoint, optional: true

  enum :channel, { email: "email", webhook: "webhook" }
  enum :status, { queued: "queued", sent: "sent", failed: "failed" }
end

# app/models/webhook_endpoint.rb
class WebhookEndpoint < ApplicationRecord
  has_many :notifications
end

# app/models/audit_log.rb
class AuditLog < ApplicationRecord
  belongs_to :actor, class_name: "User", optional: true
end
```

---

## 🧱 Recommended constraints and indexes

- **users.email:** unique index.
- **users.role, users.manager_id, users.department_id:** simple indexes.
- **time_off_types.key:** unique index.
- **time_off_policies:** composite index `(time_off_type_id, department_id, effective_from, effective_to)`.
- **leave_balances:** unique index `(user_id, time_off_type_id, period_start, period_end)`.
- **time_off_requests:**
  - `CHECK (start_date <= end_date)`
  - `date_span` as `daterange` + GiST index.
  - **Exclusion constraint** GiST: `(user_id WITH =, date_span WITH &&)` with condition `WHERE (status IN ('pending_approval','approved'))`.

---

## 🔄 States and workflow

- **TimeOffRequest.status:**
  - `draft → pending_approval → approved | denied`
  - `approved → canceled` (optional, with time window validation)
- **Approval.action:** records each transition with `actor_id` and `comment`.
- **Notifications:** generated by callbacks/services on state change (`approved/denied`), with retries (Sidekiq) and optional DLQ.

---

## 📐 Domain services (suggested)

- `AccrualCalculator` — calculates accruals per period/policy.
- `OverlapChecker` — validates overlaps (SQL with `daterange` + GiST).
- `BalanceService` — determines `remaining` and validates `allow_negative_balance`.
- `DecisionService` — applies approval/denial, generates `Approval` and triggers notifications.
- `Notifier` — email/webhook with exponential backoff; idempotency via `notification_key`.

---

## 🧪 Initial seeds (example)

- Departments: `Sales`, `Engineering`, `HR`.
- TimeOffTypes: `vacation(paid)`, `sick(paid)`, `unpaid(unpaid)`.
- Global policies: `vacation: 15 days/year (accrual monthly 1.25)`, `sick: 5`, `unpaid: 0 (no accrual)`.
- Demo users: `admin`, `manager`, `employee` with hierarchy.

---

## 📝 Implementation notes

- Calculate `days` with **business days**: exclude weekends and cross-check with `holidays`.
- Save `policy_snapshot` (jsonb) in `time_off_requests` at request creation for auditing/determinism.
- Avoid heavy logic in AR callbacks: move to **services** and **transactions**.
- For large reports, use **parameterized scopes** and `COPY TO CSV` in background jobs.

---
