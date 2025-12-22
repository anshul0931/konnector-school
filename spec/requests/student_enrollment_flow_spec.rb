require 'rails_helper'

RSpec.describe "Student Enrollment Flow", type: :request do
  before do
    @school = School.create!(name: "Test School", address: "Indore")
    @course = @school.courses.create!(name: "Rails", duration: "3 months")
    @batch = @course.batches.create!(name: "Batch A")

    @student = User.create!(
      email: "student@test.com",
      password: "123456",
      role: :student
    )
    sign_in @student
  end

  it "shows available batches" do
    get student_batches_path
    expect(response).to have_http_status(:success)
  end

  it "creates enrollment request" do
    expect {
      post student_enrollments_path, params: { batch_id: @batch.id }
    }.to change(Enrollment, :count).by(1)

    expect(Enrollment.last.pending?).to be true
  end
end
