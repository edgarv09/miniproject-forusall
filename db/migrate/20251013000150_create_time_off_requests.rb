class CreateTimeOffRequests < ActiveRecord::Migration[8.0]
  def change
    create_table :time_off_requests do |t|
      t.references :user, null: false, foreign_key: true
      t.references :time_off_type, null: false, foreign_key: true
      t.string :status
      t.date :start_date
      t.date :end_date
      t.decimal :days
      t.text :reason
      t.references :manager, null: true, foreign_key: { to_table: :users }
      t.datetime :approved_at
      t.datetime :denied_at
      t.text :decision_comment
      t.jsonb :policy_snapshot

      t.timestamps
    end
  end
end
