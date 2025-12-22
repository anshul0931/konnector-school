class Admin::SchoolAdminsController < Admin::BaseController
  def index
    @school_admins = User.school_admin
  end

  def new
    @school_admin = User.new
  end

  def create
    @school_admin = User.new(school_admin_params)
    @school_admin.role = :school_admin

    if @school_admin.save
      redirect_to admin_school_admins_path
    else
      render :new
    end
  end

  private

  def school_admin_params
    params.require(:user).permit(:email, :password, :school_id, :name)
  end
end
