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
end
