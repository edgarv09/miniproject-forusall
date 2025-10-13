# Definitive commands for model generation and fixes (rails generate, seeds, migrations)

This file gathers all the commands and steps exactly as they should be executed to produce a database and models ready (free of errors like incorrect references, required columns, enums, etc).

---

## 1. Scaffold command for each model

### 1.1 TimeOffType

```sh
rails generate scaffold TimeOffType key:string:uniq name:string paid:boolean requires_approval:boolean
```

### 1.2 TimeOffPolicy *(department can be NULL and references TimeOffType)*

```sh
rails generate scaffold TimeOffPolicy time_off_type:references department:references yearly_allowance_days:decimal accrual_period:string accrual_rate_per_period:decimal allow_negative_balance:boolean effective_from:date effective_to:date
```

After generating, edit the corresponding migration to ensure the department field is nullable:

```ruby
# db/migrate/XXXX_create_time_off_policies.rb
t.references :department, null: true, foreign_key: true  # instead of null: false
```

### 1.3 LeaveBalance

```sh
rails generate scaffold LeaveBalance user:references time_off_type:references period_start:date period_end:date opening_balance:decimal accrued:decimal used:decimal remaining:decimal
```

### 1.4 Holiday

```sh
rails generate scaffold Holiday date:date name:string country_code:string region:string
```

### 1.5 TimeOffRequest *(manager must be a reference to users)*

```sh
rails generate scaffold TimeOffRequest user:references time_off_type:references status:string start_date:date end_date:date days:decimal reason:text manager:references approved_at:datetime denied_at:datetime decision_comment:text policy_snapshot:jsonb
```

Then, edit the migration for the manager field:

```ruby
# db/migrate/XXXX_create_time_off_requests.rb
t.references :manager, null: true, foreign_key: { to_table: :users }
```

### 1.6 Approval *(actor references users)*

```sh
rails generate scaffold Approval time_off_request:references actor:references action:string comment:text
```

Then, edit the migration for the actor field:

```ruby
# db/migrate/XXXX_create_approvals.rb
t.references :actor, null: false, foreign_key: { to_table: :users }
```

### 1.7 Notification *(webhook_endpoint can be NULL and without foreign key until its table is created)*

```sh
rails generate scaffold Notification user:references time_off_request:references webhook_endpoint:references channel:string event_type:string payload:jsonb status:string attempts:integer last_error:text
```

Edit the migration for:

```ruby
# db/migrate/XXXX_create_notifications.rb
t.references :webhook_endpoint, null: true, foreign_key: false # to avoid table not existing error in migrations
# If you want the foreign key, add it manually later or create the WebhookEndpoint table before this step.
```

### 1.8 WebhookEndpoint

```sh
rails generate scaffold WebhookEndpoint name:string url:string secret:string active:boolean
```

### 1.9 AuditLog *(actor references users, can be null)*

```sh
rails generate scaffold AuditLog actor:references entity_type:string entity_id:bigint action:string metadata:jsonb
```

Edit migration:

```ruby
# db/migrate/XXXX_create_audit_logs.rb
t.references :actor, null: true, foreign_key: { to_table: :users }
```

## 2. Additional recommended migrations

**Add constraints and indexing:**

```sh
rails generate migration AddConstraintsAndIndexes
```

And then edit to include CHECK constraints (see project details) and indexes for uniqueness and performance.

**If you need department nullable in other tables, create update migrations:**

```sh
rails generate migration ChangeDepartmentIdToNullableInTimeOffPolicies
# and then in the migration
def change
  change_column_null :time_off_policies, :department_id, true
end
```

## 3. Idempotent seeds

- Use `find_or_create_by!` instead of `create!` for all catalog objects (departments, time off types, demo users).
- For dependent data, use explicit IDs or references; never assume order or ids.
- See example in the final `db/seeds.rb`.

## 4. Notes for whoever follows the plan

- Manually review each generated migration and adjust if the reference should point to another table (users/actors/managers).
- Any enum that might overlap with reserved words should be renamed before migrating (`none`→`no_accrual`).
- Migrations must run without errors before running `db:seed`.
- If the plan is run again, seeds should not throw uniqueness errors.

**With these commands and fixes all relationships are correct and ready to proceed to business logic/API/UI.**
</file>
