class DashboardController < ApplicationController
  def index
    return redirect_to school_admin_courses_path if current_user.school_admin?
    return redirect_to student_batches_path if current_user.student?

    render plain: "Admin handled separately"
  end
end