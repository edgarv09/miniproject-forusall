class CreateHolidays < ActiveRecord::Migration[8.0]
  def change
    create_table :holidays do |t|
      t.date :date
      t.string :name
      t.string :country_code
      t.string :region

      t.timestamps
    end
  end
end
