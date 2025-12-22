# app/controllers/student/students_controller.rb
class Student::StudentsController < ApplicationController
  before_action :require_student

  def classmates
    batch = current_user.batches.first
    @classmates = batch ? batch.students.where.not(id: current_user.id) : []
  end
end
