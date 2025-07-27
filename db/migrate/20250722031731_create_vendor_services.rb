class CreateVendorServices < ActiveRecord::Migration[8.0]
  def change
    create_table :vendor_services do |t|
      t.string :vendor_name
      t.string :service_category
      t.string :Price
      t.string :vendor_contact
      t.string :service_desc

      t.timestamps
    end
  end
end
