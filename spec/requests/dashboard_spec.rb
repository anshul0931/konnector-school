require 'rails_helper'

RSpec.describe "Dashboard", type: :request do
  it "loads dashboard page for logged in user" do
    user = User.create!(
      email: "u@test.com",
      password: "123456",
      role: :student
    )

    sign_in user
    get root_path

    expect(response).to have_http_status(:redirect)
  end
end
