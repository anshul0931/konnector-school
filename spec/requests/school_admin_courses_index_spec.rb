require 'rails_helper'

RSpec.describe "SchoolAdmin Courses Index", type: :request do
  it "loads courses page" do
    school = School.create!(name: "Test", address: "Indore")
    admin = User.create!(
      email: "admin@test.com",
      password: "123456",
      role: :school_admin,
      school: school
    )

    sign_in admin
    get school_admin_courses_path

    expect(response).to have_http_status(:success)
  end
end
