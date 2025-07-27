class RemoveVendorNameFromVendorServices < ActiveRecord::Migration[8.0]
  def change
    remove_column :vendor_services, :vendor_name, :string
  end
end
