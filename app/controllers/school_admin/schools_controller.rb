# app/controllers/school_admin/schools_controller.rb
class SchoolAdmin::SchoolsController < ApplicationController
  before_action :require_school_admin

  def edit
    @school = current_user.school
  end

  def update
    current_user.school.update!(school_params)
    redirect_to root_path
  end

  private

  def school_params
    params.require(:school).permit(:name, :address)
  end
end
