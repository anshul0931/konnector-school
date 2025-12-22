class SchoolAdmin::BatchesController < ApplicationController
  before_action :require_school_admin

  def index
    redirect_to admin_schools_path, alert: "Please create a school first" and return if current_school.nil?

    @batches = Batch.joins(:course)
                    .where(courses: { school_id: current_school.id })
  end

  def new
    @batch = Batch.new
  end

  def create
    Batch.create!(batch_params)
    redirect_to school_admin_batches_path, notice: "Batch created successfully"
  end

  private

  def batch_params
    params.require(:batch)
          .permit(:name, :start_date, :end_date, :course_id)
  end
end
