require "rails_helper"

RSpec.describe "Admin::SchoolAdmins", type: :request do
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

  it "loads school admins index" do
    get admin_school_admins_path
    expect(response).to have_http_status(:success)
  end

  it "creates school admin" do
    post admin_school_admins_path, params: {
      user: {
        email: "sa@test.com",
        password: "password",
        role: "school_admin",
        school_id: school.id
      }
    }

    expect(User.where(role: :school_admin).count).to eq(1)
  end
end
