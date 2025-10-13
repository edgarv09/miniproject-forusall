class CreateAuditLogs < ActiveRecord::Migration[8.0]
  def change
    create_table :audit_logs do |t|
      t.references :actor, null: true, foreign_key: { to_table: :users }
      t.string :entity_type
      t.bigint :entity_id
      t.string :action
      t.jsonb :metadata

      t.timestamps
    end
  end
end
