require "application_system_test_case"

class VendorServicesTest < ApplicationSystemTestCase
  setup do
    @vendor_service = vendor_services(:one)
  end

  test "visiting the index" do
    visit vendor_services_url
    assert_selector "h1", text: "Vendor services"
  end

  test "should create vendor service" do
    visit vendor_services_url
    click_on "New vendor service"

    fill_in "Price", with: @vendor_service.Price
    fill_in "Service category", with: @vendor_service.service_category
    fill_in "Service desc", with: @vendor_service.service_desc
    fill_in "Vendor contact", with: @vendor_service.vendor_contact
    fill_in "Vendor name", with: @vendor_service.vendor_name
    click_on "Create Vendor service"

    assert_text "Vendor service was successfully created"
    click_on "Back"
  end

  test "should update Vendor service" do
    visit vendor_service_url(@vendor_service)
    click_on "Edit this vendor service", match: :first

    fill_in "Price", with: @vendor_service.Price
    fill_in "Service category", with: @vendor_service.service_category
    fill_in "Service desc", with: @vendor_service.service_desc
    fill_in "Vendor contact", with: @vendor_service.vendor_contact
    fill_in "Vendor name", with: @vendor_service.vendor_name
    click_on "Update Vendor service"

    assert_text "Vendor service was successfully updated"
    click_on "Back"
  end

  test "should destroy Vendor service" do
    visit vendor_service_url(@vendor_service)
    click_on "Destroy this vendor service", match: :first

    assert_text "Vendor service was successfully destroyed"
  end
end
