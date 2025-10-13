# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.0].define(version: 2025_10_13_000813) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"
  enable_extension "pg_trgm"
  enable_extension "uuid-ossp"

  create_table "approvals", force: :cascade do |t|
    t.bigint "time_off_request_id", null: false
    t.bigint "actor_id", null: false
    t.string "action"
    t.text "comment"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["actor_id"], name: "index_approvals_on_actor_id"
    t.index ["time_off_request_id", "created_at"], name: "index_approvals_on_time_off_request_id_and_created_at"
    t.index ["time_off_request_id"], name: "index_approvals_on_time_off_request_id"
  end

  create_table "audit_logs", force: :cascade do |t|
    t.bigint "actor_id"
    t.string "entity_type"
    t.bigint "entity_id"
    t.string "action"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["actor_id", "created_at"], name: "index_audit_logs_on_actor_id_and_created_at"
    t.index ["actor_id"], name: "index_audit_logs_on_actor_id"
    t.index ["entity_type", "entity_id"], name: "index_audit_logs_on_entity_type_and_entity_id"
  end

  create_table "departments", force: :cascade do |t|
    t.string "name"
    t.string "code"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "holidays", force: :cascade do |t|
    t.date "date"
    t.string "name"
    t.string "country_code"
    t.string "region"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["date"], name: "index_holidays_on_date"
  end

  create_table "leave_balances", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "time_off_type_id", null: false
    t.date "period_start"
    t.date "period_end"
    t.decimal "opening_balance"
    t.decimal "accrued"
    t.decimal "used"
    t.decimal "remaining"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["time_off_type_id"], name: "index_leave_balances_on_time_off_type_id"
    t.index ["user_id", "time_off_type_id", "period_start", "period_end"], name: "index_leave_balances_unique", unique: true
    t.index ["user_id"], name: "index_leave_balances_on_user_id"
    t.check_constraint "opening_balance >= 0::numeric AND accrued >= 0::numeric AND used >= 0::numeric AND remaining >= 0::numeric", name: "check_positive_balances"
  end

  create_table "notifications", force: :cascade do |t|
    t.bigint "user_id"
    t.bigint "time_off_request_id"
    t.bigint "webhook_endpoint_id"
    t.string "channel"
    t.string "event_type"
    t.jsonb "payload"
    t.string "status"
    t.integer "attempts"
    t.text "last_error"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["event_type", "status"], name: "index_notifications_on_event_type_and_status"
    t.index ["time_off_request_id"], name: "index_notifications_on_time_off_request_id"
    t.index ["user_id", "status"], name: "index_notifications_on_user_id_and_status"
    t.index ["user_id"], name: "index_notifications_on_user_id"
    t.index ["webhook_endpoint_id"], name: "index_notifications_on_webhook_endpoint_id"
  end

  create_table "roles", force: :cascade do |t|
    t.string "name"
    t.string "resource_type"
    t.bigint "resource_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name", "resource_type", "resource_id"], name: "index_roles_on_name_and_resource_type_and_resource_id"
    t.index ["resource_type", "resource_id"], name: "index_roles_on_resource"
  end

  create_table "time_off_policies", force: :cascade do |t|
    t.bigint "time_off_type_id", null: false
    t.bigint "department_id"
    t.decimal "yearly_allowance_days"
    t.string "accrual_period"
    t.decimal "accrual_rate_per_period"
    t.boolean "allow_negative_balance"
    t.date "effective_from"
    t.date "effective_to"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["department_id"], name: "index_time_off_policies_on_department_id"
    t.index ["time_off_type_id", "department_id", "effective_from", "effective_to"], name: "index_time_off_policies_on_composite"
    t.index ["time_off_type_id"], name: "index_time_off_policies_on_time_off_type_id"
    t.check_constraint "yearly_allowance_days >= 0::numeric AND accrual_rate_per_period >= 0::numeric", name: "check_positive_allowance"
  end

  create_table "time_off_requests", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "time_off_type_id", null: false
    t.string "status"
    t.date "start_date"
    t.date "end_date"
    t.decimal "days"
    t.text "reason"
    t.bigint "manager_id"
    t.datetime "approved_at"
    t.datetime "denied_at"
    t.text "decision_comment"
    t.jsonb "policy_snapshot"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.daterange "date_span"
    t.index ["date_span"], name: "index_time_off_requests_on_date_span", using: :gist
    t.index ["manager_id"], name: "index_time_off_requests_on_manager_id"
    t.index ["start_date", "end_date"], name: "index_time_off_requests_on_start_date_and_end_date"
    t.index ["time_off_type_id"], name: "index_time_off_requests_on_time_off_type_id"
    t.index ["user_id", "status"], name: "index_time_off_requests_on_user_id_and_status"
    t.index ["user_id"], name: "index_time_off_requests_on_user_id"
    t.check_constraint "days >= 0::numeric", name: "check_positive_days"
    t.check_constraint "start_date <= end_date", name: "check_start_before_end"
  end

  create_table "time_off_types", force: :cascade do |t|
    t.string "key"
    t.string "name"
    t.boolean "paid"
    t.boolean "requires_approval"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["key"], name: "index_time_off_types_on_key", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.string "name"
    t.string "role"
    t.integer "department_id"
    t.integer "manager_id"
    t.date "hired_on"
    t.boolean "active"
    t.string "time_zone"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  create_table "users_roles", id: false, force: :cascade do |t|
    t.bigint "user_id"
    t.bigint "role_id"
    t.index ["role_id"], name: "index_users_roles_on_role_id"
    t.index ["user_id", "role_id"], name: "index_users_roles_on_user_id_and_role_id"
    t.index ["user_id"], name: "index_users_roles_on_user_id"
  end

  create_table "webhook_endpoints", force: :cascade do |t|
    t.string "name"
    t.string "url"
    t.string "secret"
    t.boolean "active"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "approvals", "time_off_requests"
  add_foreign_key "approvals", "users", column: "actor_id"
  add_foreign_key "audit_logs", "users", column: "actor_id"
  add_foreign_key "leave_balances", "time_off_types"
  add_foreign_key "leave_balances", "users"
  add_foreign_key "notifications", "time_off_requests"
  add_foreign_key "notifications", "users"
  add_foreign_key "time_off_policies", "departments"
  add_foreign_key "time_off_policies", "time_off_types"
  add_foreign_key "time_off_requests", "time_off_types"
  add_foreign_key "time_off_requests", "users"
  add_foreign_key "time_off_requests", "users", column: "manager_id"
end
