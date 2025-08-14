class HomeController < ApplicationController

def index
    @services = Service.all.includes(:user)
end
end
