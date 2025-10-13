class CreateTimeOffPolicies < ActiveRecord::Migration[8.0]
  def change
    create_table :time_off_policies do |t|
      t.references :time_off_type, null: false, foreign_key: true
      t.references :department, null: true, foreign_key: true
      t.decimal :yearly_allowance_days
      t.string :accrual_period
      t.decimal :accrual_rate_per_period
      t.boolean :allow_negative_balance
      t.date :effective_from
      t.date :effective_to

      t.timestamps
    end
  end
end
