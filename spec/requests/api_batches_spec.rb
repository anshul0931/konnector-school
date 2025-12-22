require 'rails_helper'

RSpec.describe "API::Batches", type: :request do
  it "returns list of batches" do
    school = School.create!(name: "Test", address: "Indore")
    course = school.courses.create!(name: "Rails", duration: "3 months")
    course.batches.create!(name: "Batch A")

    get "/api/v1/batches"

    expect(response).to have_http_status(:success)
  end
end
