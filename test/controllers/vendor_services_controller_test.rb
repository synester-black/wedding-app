require "test_helper"

class VendorServicesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @vendor_service = vendor_services(:one)
  end

  test "should get index" do
    get vendor_services_url
    assert_response :success
  end

  test "should get new" do
    get new_vendor_service_url
    assert_response :success
  end

  test "should create vendor_service" do
    assert_difference("VendorService.count") do
      post vendor_services_url, params: { vendor_service: { Price: @vendor_service.Price, service_category: @vendor_service.service_category, service_desc: @vendor_service.service_desc, vendor_contact: @vendor_service.vendor_contact, vendor_name: @vendor_service.vendor_name } }
    end

    assert_redirected_to vendor_service_url(VendorService.last)
  end

  test "should show vendor_service" do
    get vendor_service_url(@vendor_service)
    assert_response :success
  end

  test "should get edit" do
    get edit_vendor_service_url(@vendor_service)
    assert_response :success
  end

  test "should update vendor_service" do
    patch vendor_service_url(@vendor_service), params: { vendor_service: { Price: @vendor_service.Price, service_category: @vendor_service.service_category, service_desc: @vendor_service.service_desc, vendor_contact: @vendor_service.vendor_contact, vendor_name: @vendor_service.vendor_name } }
    assert_redirected_to vendor_service_url(@vendor_service)
  end

  test "should destroy vendor_service" do
    assert_difference("VendorService.count", -1) do
      delete vendor_service_url(@vendor_service)
    end

    assert_redirected_to vendor_services_url
  end
end
