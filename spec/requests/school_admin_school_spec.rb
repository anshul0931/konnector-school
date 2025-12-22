require "rails_helper"

RSpec.describe "SchoolAdmin::Schools", type: :request do
  let!(:school) { School.create!(name: "Old Name", address: "Indore") }

  let!(:school_admin) do
    User.create!(
      email: "sa@test.com",
      password: "password",
      role: :school_admin,
      school: school
    )
  end

  let!(:admin) do
    User.create!(
      email: "admin@test.com",
      password: "password",
      role: :admin
    )
  end

  it "allows school admin to edit school" do
    sign_in school_admin
    get edit_school_admin_school_path
    expect(response).to have_http_status(:success)
  end

  it "allows admin to update school" do
    sign_in admin
    patch school_admin_school_path, params: {
      school: { name: "New Name", address: "Bhopal" }
    }

    expect(school.reload.name).to eq("New Name")
  end
end
