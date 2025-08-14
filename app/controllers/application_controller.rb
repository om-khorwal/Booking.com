class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  before_action :set_cache_buster
  before_action :configure_permitted_parameters, if: :devise_controller?

  protected

  # Permit extra Devise parameters if needed (remove :role, :services, :cost if not used)
  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: []) # No extra keys needed
    devise_parameter_sanitizer.permit(:account_update, keys: [])
  end

  private

  # Redirect after sign in or sign up to the common dashboard
  def after_sign_in_path_for(resource)
    dashboard_path
  end

  # Redirect after sign out to the sign-in page
  def after_sign_out_path_for(resource_or_scope)
    new_user_session_path
  end

private

def set_cache_buster
  response.headers["Cache-Control"] = "no-cache, no-store, max-age=0, must-revalidate"
  response.headers["Pragma"] = "no-cache"
  response.headers["Expires"] = "Fri, 01 Jan 1990 00:00:00 GMT"
end

end
