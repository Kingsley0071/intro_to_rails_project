class ApplicationController < ActionController::Base
  helper_method :current_user

  private

  def current_user
    User.first # Or your logic for selecting the logged-in user
  end
end
