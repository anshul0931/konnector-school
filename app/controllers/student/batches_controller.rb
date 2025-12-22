# app/controllers/student/batches_controller.rb
class Student::BatchesController < ApplicationController
  before_action :require_student

  def index
    @batches = Batch.all
  end
end
