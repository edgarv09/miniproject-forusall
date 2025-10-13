class CreateTimeOffTypes < ActiveRecord::Migration[8.0]
  def change
    create_table :time_off_types do |t|
      t.string :key
      t.string :name
      t.boolean :paid
      t.boolean :requires_approval

      t.timestamps
    end
    add_index :time_off_types, :key, unique: true
  end
end
