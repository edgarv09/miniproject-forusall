class CreateNotifications < ActiveRecord::Migration[8.0]
  def change
    create_table :notifications do |t|
      t.references :user, null: true, foreign_key: true
      t.references :time_off_request, null: true, foreign_key: true
      t.references :webhook_endpoint, null: true, foreign_key: false
      t.string :channel
      t.string :event_type
      t.jsonb :payload
      t.string :status
      t.integer :attempts
      t.text :last_error

      t.timestamps
    end
  end
end
