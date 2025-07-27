class CreateServices < ActiveRecord::Migration[8.0]
  def change
    create_table :services do |t|
      t.string :vendor_name
      t.string :service_type
      t.string :service_name
      t.integer :vendor_price
      t.string :vendor_contact_no
      t.string :vendor_email
      t.string :vendor_location
      t.string :vendor_web

      t.timestamps
    end
  end
end
