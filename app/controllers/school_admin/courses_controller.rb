class SchoolAdmin::CoursesController < ApplicationController
  before_action :require_school_admin

  def index
    redirect_to admin_schools_path, alert: "Please create a school first" and return if current_school.nil?
    @courses = current_school.courses
  end

  def new
    @course = Course.new
  end

  def create
    current_school.courses.create!(course_params)
    redirect_to school_admin_courses_path, notice: "Course created successfully"
  end

  private

  def course_params
    params.require(:course).permit(:name, :duration)
  end
end
