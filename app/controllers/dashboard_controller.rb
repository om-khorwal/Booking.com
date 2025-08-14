class DashboardController < ApplicationController
    before_action :authenticate_user!   # <-- this ensures user must be signed in

  def index
    @servicescount = current_user.services.count
  end

  
end
