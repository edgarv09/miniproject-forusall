class CreateLeaveBalances < ActiveRecord::Migration[8.0]
  def change
    create_table :leave_balances do |t|
      t.references :user, null: false, foreign_key: true
      t.references :time_off_type, null: false, foreign_key: true
      t.date :period_start
      t.date :period_end
      t.decimal :opening_balance
      t.decimal :accrued
      t.decimal :used
      t.decimal :remaining

      t.timestamps
    end
  end
end
