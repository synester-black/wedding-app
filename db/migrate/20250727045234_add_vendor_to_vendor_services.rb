class AddVendorToVendorServices < ActiveRecord::Migration[8.0]
  def change
    add_reference :vendor_services, :vendor, null: false, foreign_key: true
  end
end
