# app/controllers/application_controller.rb
class ApplicationController < ActionController::Base
  before_action :authenticate_user!

  def require_school_admin
    redirect_to root_path unless current_user.school_admin?
  end

  def require_student
    redirect_to root_path unless current_user.student?
  end
end
