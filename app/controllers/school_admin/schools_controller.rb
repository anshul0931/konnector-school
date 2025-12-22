class SchoolAdmin::SchoolsController < ApplicationController
  before_action :require_school_admin

  def edit
    redirect_to admin_schools_path, alert: "Please create a school first" and return if current_school.nil?
    @school = current_school
  end

  def update
    current_school.update!(school_params)
    redirect_to root_path, notice: "School updated successfully"
  end

  private

  def school_params
    params.require(:school).permit(:name, :address)
  end
end
