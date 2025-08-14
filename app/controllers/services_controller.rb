class ServicesController < ApplicationController
  before_action :authenticate_user!

  def new
    @service = Service.new
  end

  def create
    @service = current_user.services.build(service_params)
    if @service.save
      redirect_to root_path, notice: "Service added successfully!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @service = Service.find(params[:id])
  end

  def destroy
    @service = Service.find(params[:id])
    @service.destroy
    redirect_to root_path, notice: "Service deleted successfully!"
  end

  def myservices
    @services = current_user.services
  end
  private

  def service_params
  params.require(:service).permit(:name, :description, :price)
  end
end
