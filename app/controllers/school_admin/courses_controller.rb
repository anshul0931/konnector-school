# app/controllers/school_admin/courses_controller.rb
class SchoolAdmin::CoursesController < ApplicationController
  before_action :require_school_admin

  def index
    @courses = current_user.school.courses
  end

  def new
    @course = Course.new
  end

  def create
    current_user.school.courses.create!(course_params)
    redirect_to school_admin_courses_path
  end

  private

  def course_params
    params.require(:course).permit(:name, :duration)
  end
end
