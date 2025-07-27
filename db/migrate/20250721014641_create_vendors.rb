class CreateVendors < ActiveRecord::Migration[8.0]
  def change
    create_table :vendors do |t|
      t.string :vendor_name
      t.string :vendor_location
      t.string :vendor_category
      t.string :vendor_contact
      t.string :vendor_email

      t.timestamps
    end
  end
end
