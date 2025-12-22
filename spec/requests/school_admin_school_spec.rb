require 'rails_helper'

RSpec.describe "SchoolAdmin School", type: :request do
  it "updates school info" do
    school = School.create!(name: "Old", address: "Indore")
    admin = User.create!(
      email: "admin@test.com",
      password: "123456",
      role: :school_admin,
      school: school
    )

    sign_in admin

    patch school_admin_school_path, params: {
      school: { name: "New Name" }
    }

    expect(school.reload.name).to eq("New Name")
  end
end
