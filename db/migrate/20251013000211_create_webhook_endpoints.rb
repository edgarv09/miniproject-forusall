class CreateWebhookEndpoints < ActiveRecord::Migration[8.0]
  def change
    create_table :webhook_endpoints do |t|
      t.string :name
      t.string :url
      t.string :secret
      t.boolean :active

      t.timestamps
    end
  end
end
