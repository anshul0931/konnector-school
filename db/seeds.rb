# school = School.create!(name: "Demo School", address: "Indore")

# User.create!(
#   email: "schooladmin@test.com",
#   password: "password123",
#   role: :school_admin,
#   school: school
# )

# User.create!(
#   email: "student@test.com",
#   password: "password123",
#   role: :student
# )
# Clear old data (safe for dev)
Enrollment.destroy_all
Batch.destroy_all
Course.destroy_all
User.destroy_all
School.destroy_all

puts "🌱 Seeding started..."

# 1️⃣ School
school = School.create!(
  name: "Demo School",
  address: "Indore"
)

puts "✅ School created"

# 2️⃣ School Admin
school_admin = User.create!(
  email: "schooladmin@test.com",
  password: "password123",
  role: :school_admin,
  school: school,
  name: "School Admin"
)

puts "✅ School Admin created"

# 3️⃣ Course
course = school.courses.create!(
  name: "Ruby on Rails",
  duration: "3 Months"
)

puts "✅ Course created"

# 4️⃣ Batch
batch = course.batches.create!(
  name: "Batch A",
  start_date: Date.today,
  end_date: Date.today + 90
)

puts "✅ Batch created"

# 5️⃣ Students
student1 = User.create!(
  email: "student1@test.com",
  password: "password123",
  role: :student,
  name: "Student One"
)

student2 = User.create!(
  email: "student2@test.com",
  password: "password123",
  role: :student,
  name: "Student Two"
)

puts "✅ Students created"

# 6️⃣ Approved Enrollments (VERY IMPORTANT)
Enrollment.create!(
  user: student1,
  batch: batch,
  status: :approved
)

Enrollment.create!(
  user: student2,
  batch: batch,
  status: :approved
)

puts "✅ Enrollments approved"

puts "🎉 Seeding completed successfully!"
