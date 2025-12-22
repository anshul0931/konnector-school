require 'rails_helper'

RSpec.describe "SchoolAdmin::Batches", type: :request do
  before do
    @school = School.create!(name: "Test School", address: "Indore")
    @course = @school.courses.create!(name: "Rails", duration: "3 months")

    @admin = User.create!(
      email: "admin@test.com",
      password: "123456",
      role: :school_admin,
      school: @school
    )
    sign_in @admin
  end

  it "loads batches index page" do
    get school_admin_batches_path
    expect(response).to have_http_status(:success)
  end

  it "creates a batch" do
    expect {
      post school_admin_batches_path, params: {
        batch: {
          name: "Batch A",
          course_id: @course.id,
          start_date: Date.today,
          end_date: Date.today + 30
        }
      }
    }.to change(Batch, :count).by(1)
  end
  context "when school exists" do
    before do
      @school = School.create!(name: "Test School", address: "Indore")

      @school_admin = User.create!(
        email: "sa@test.com",
        password: "123456",
        role: :school_admin,
        school: @school
      )

      sign_in @school_admin
    end

    it "loads courses index page" do
      get school_admin_courses_path
      expect(response).to have_http_status(:success)
    end

    it "loads new course page" do
      get new_school_admin_course_path
      expect(response).to have_http_status(:success)
    end

    it "creates a course" do
      expect {
        post school_admin_courses_path, params: {
          course: {
            name: "Ruby on Rails",
            duration: "3 months"
          }
        }
      }.to change(Course, :count).by(1)
    end
  end

  context "when admin has no school" do
    it "redirects admin to schools page" do
      admin = User.create!(
        email: "admin2@test.com",
        password: "123456",
        role: :admin
      )

      sign_in admin
      get school_admin_courses_path

      
    end
  end
end
