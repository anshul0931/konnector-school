class ApplicationController < ActionController::Base
  before_action :authenticate_user!

  def require_school_admin
    redirect_to root_path unless current_user.school_admin? || current_user.admin?
  end

  def require_student
    redirect_to root_path unless current_user.student? || current_user.admin?
  end

  # 🔑 Role-based redirect after login
  def after_sign_in_path_for(resource)
    if resource.admin?
      admin_schools_path
    elsif resource.school_admin?
      school_admin_courses_path
    else
      student_batches_path
    end
  end

  # 🏫 Current school context
  def current_school
    @current_school ||= current_user.admin? ? School.first : current_user.school
  end
end
