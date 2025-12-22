require "rails_helper"

RSpec.describe "Admin::Schools", type: :request do
  let!(:admin) do
    User.create!(
      email: "admin@test.com",
      password: "password",
      role: :admin
    )
  end

  let!(:school) do
    School.create!(name: "Test School", address: "Indore")
  end

  before { sign_in admin }

  it "loads schools index" do
    get admin_schools_path
    expect(response).to have_http_status(:success)
  end
end
