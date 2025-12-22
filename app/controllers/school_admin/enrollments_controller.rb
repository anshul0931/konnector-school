# app/controllers/school_admin/enrollments_controller.rb
class SchoolAdmin::EnrollmentsController < ApplicationController
  before_action :require_school_admin

  def index
    @enrollments = Enrollment
      .joins(batch: :course)
      .where(courses: { school_id: current_user.school_id })
      .pending
  end

  def update
    enrollment = Enrollment.find(params[:id])
    enrollment.update!(status: params[:status])
    redirect_to school_admin_enrollments_path
  end
end
