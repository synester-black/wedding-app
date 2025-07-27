class AddVendorIdToVendor < ActiveRecord::Migration[8.0]
  def change
    add_column :vendors, :vendor_id, :integer
    add_index :vendors, :vendor_id
  end
end
