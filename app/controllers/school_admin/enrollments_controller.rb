class SchoolAdmin::EnrollmentsController < ApplicationController
  before_action :require_school_admin

  def index
    redirect_to admin_schools_path, alert: "Please create a school first" and return if current_school.nil?

    @enrollments = Enrollment
      .joins(batch: :course)
      .where(courses: { school_id: current_school.id })
      .pending
  end

  def update
    enrollment = Enrollment.find(params[:id])
    enrollment.update!(status: params[:status])
    redirect_to school_admin_enrollments_path, notice: "Enrollment updated successfully"
  end
end
