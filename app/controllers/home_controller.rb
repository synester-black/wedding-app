class HomeController < ApplicationController
  def index
  end
  def about
  end
  def contact 
  end  
  def planning_tools
  end
  def services
    @services = Service.all
  end
  def vendors
    @vendors = Vendor.all
  end
  def vendor_services
    @vendor_services = VendorService.all
  end
  
end
