# app/controllers/student/enrollments_controller.rb
class Student::EnrollmentsController < ApplicationController
  before_action :require_student

  def index
    @enrollments = current_user.enrollments
  end

  def create
    Enrollment.create!(
      user: current_user,
      batch_id: params[:batch_id],
      status: :pending
    )
    redirect_to student_enrollments_path
  end
end
