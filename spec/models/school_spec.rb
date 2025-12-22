require 'rails_helper'

RSpec.describe School, type: :model do
  it "can have many courses" do
    school = School.create!(name: "Test", address: "Indore")
    school.courses.create!(name: "Rails", duration: "3 months")
    expect(school.courses.count).to eq(1)
  end
end
