# app/controllers/school_admin/batches_controller.rb
class SchoolAdmin::BatchesController < ApplicationController
  before_action :require_school_admin

  def index
    @batches = Batch.joins(:course)
                    .where(courses: { school_id: current_user.school_id })
  end

  def new
    @batch = Batch.new
  end

  def create
    Batch.create!(batch_params)
    redirect_to school_admin_batches_path
  end

  private

  def batch_params
    params.require(:batch)
          .permit(:name, :start_date, :end_date, :course_id)
  end
end
