module Users
  class RegistrationsController < Devise::RegistrationsController
    private

    # Redirect after signup
    def after_sign_up_path_for(resource)
      dashboard_path
    end

    # Redirect after sign in
    def after_sign_in_path_for(resource)
      dashboard_path
    end
  end
end
