require 'rails_helper'

RSpec.describe "Student Classmates", type: :request do
  it "shows classmates from same batch" do
    school = School.create!(name: "Test", address: "Indore")
    course = school.courses.create!(name: "Rails", duration: "3 months")
    batch = course.batches.create!(name: "Batch A")

    s1 = User.create!(email: "a@test.com", password: "123456", role: :student)
    s2 = User.create!(email: "b@test.com", password: "123456", role: :student)

    Enrollment.create!(user: s1, batch: batch, status: :approved)
    Enrollment.create!(user: s2, batch: batch, status: :approved)

    sign_in s1
    get student_classmates_path

    expect(response.body).to include("b@test.com")
  end
end
