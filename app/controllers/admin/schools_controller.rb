class Admin::SchoolsController < Admin::BaseController
  def index
    @schools = School.all
  end

  def new
    @school = School.new
  end

  def create
    @school = School.new(school_params)
    if @school.save
      redirect_to admin_schools_path
    else
      render :new
    end
  end

  private

  def school_params
    params.require(:school).permit(:name, :address)
  end
end
