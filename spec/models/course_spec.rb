require 'rails_helper'

RSpec.describe Course, type: :model do
  it "belongs to a school" do
    school = School.create!(name: "Test", address: "Indore")
    course = school.courses.create!(name: "Rails", duration: "3 months")
    expect(course.school).to eq(school)
  end
end
