require "rails_helper"

RSpec.describe "Admin::Base access", type: :request do
  let!(:admin) do
    User.create!(
      email: "admin@test.com",
      password: "password",
      role: :admin
    )
  end

  it "allows admin to access admin area" do
    sign_in admin
    get admin_schools_path
    expect(response).to have_http_status(:success)
  end
end
