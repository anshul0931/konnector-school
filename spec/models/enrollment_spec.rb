require 'rails_helper'

RSpec.describe Enrollment, type: :model do
  it "defaults to pending status" do
    enrollment = Enrollment.new(status: :pending)
    expect(enrollment.pending?).to be true
  end
end
