require 'rails_helper'

RSpec.describe User, type: :model do
  it "has valid roles" do
    user = User.new(role: :student)
    expect(user.student?).to be true
  end

  it "can belong to a school" do
    school = School.create!(name: "Test School", address: "Indore")
    user = User.create!(email: "a@test.com", password: "123456", role: :school_admin, school: school)
    expect(user.school).to eq(school)
  end
end
