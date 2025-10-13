class AddConstraintsAndIndexes < ActiveRecord::Migration[8.0]
  def change
    # Add indexes for better performance (skip if already exists)
    add_index :time_off_types, :key, unique: true unless index_exists?(:time_off_types, :key)
    add_index :time_off_policies, [ :time_off_type_id, :department_id, :effective_from, :effective_to ],
              name: 'index_time_off_policies_on_composite'
    add_index :leave_balances, [ :user_id, :time_off_type_id, :period_start, :period_end ],
              unique: true, name: 'index_leave_balances_unique'
    add_index :time_off_requests, [ :user_id, :status ]
    add_index :time_off_requests, [ :start_date, :end_date ]
    add_index :approvals, [ :time_off_request_id, :created_at ]
    add_index :notifications, [ :user_id, :status ]
    add_index :notifications, [ :event_type, :status ]
    add_index :audit_logs, [ :entity_type, :entity_id ]
    add_index :audit_logs, [ :actor_id, :created_at ]
    add_index :holidays, :date

    # Add check constraints
    execute <<-SQL
      ALTER TABLE time_off_requests
      ADD CONSTRAINT check_start_before_end
      CHECK (start_date <= end_date);
    SQL

    execute <<-SQL
      ALTER TABLE time_off_requests
      ADD CONSTRAINT check_positive_days
      CHECK (days >= 0);
    SQL

    execute <<-SQL
      ALTER TABLE leave_balances
      ADD CONSTRAINT check_positive_balances
      CHECK (opening_balance >= 0 AND accrued >= 0 AND used >= 0 AND remaining >= 0);
    SQL

    execute <<-SQL
      ALTER TABLE time_off_policies
      ADD CONSTRAINT check_positive_allowance
      CHECK (yearly_allowance_days >= 0 AND accrual_rate_per_period >= 0);
    SQL

    # Add daterange column and GiST index for overlap detection
    add_column :time_off_requests, :date_span, :daterange
    add_index :time_off_requests, :date_span, using: :gist

    # Update existing records to populate date_span
    execute <<-SQL
      UPDATE time_off_requests
      SET date_span = daterange(start_date, end_date, '[]')
      WHERE date_span IS NULL;
    SQL
  end
end
