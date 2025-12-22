require 'rails_helper'

RSpec.describe "SchoolAdmin::Enrollments", type: :request do
  it "approves an enrollment" do
    school = School.create!(name: "Test", address: "Indore")
    course = school.courses.create!(name: "Rails", duration: "3 months")
    batch = course.batches.create!(name: "Batch A")

    admin = User.create!(email: "admin@test.com", password: "123456",
                         role: :school_admin, school: school)

    student = User.create!(email: "student@test.com", password: "123456",
                           role: :student)

    enrollment = Enrollment.create!(
      user: student,
      batch: batch,
      status: :pending
    )

    sign_in admin

    patch school_admin_enrollment_path(enrollment),
          params: { status: "approved" }

    expect(enrollment.reload.approved?).to be true
  end
end
