# Konnector.ai – School Management System (RoR Assignment)

This is a Ruby on Rails application built as part of the **Konnector.ai assignment**.  
The application allows management of **Schools, Courses, Batches, and Students** with strict **role-based access control**.

---

## 🚀 Tech Stack

- Ruby 3.2
- Rails 7.2
- PostgreSQL
- Devise (Authentication)
- RSpec (Testing)
- SimpleCov (Code Coverage)

---

## 👥 User Roles & Responsibilities

### 🔑 Admin
- Create and manage **Schools**
- Create and manage **School Admins**
- Can access **all SchoolAdmin functionalities**
- Platform-level control

### 🏫 School Admin
- Update school details
- Create **Courses**
- Create **Batches**
- Review & approve/reject **Student Enrollment Requests**
- Final authority for adding students to batches

### 🎓 Student
- View available batches
- Raise enrollment requests
- View classmates from the same batch

---

## 🧠 Core Design Decisions

- Students **cannot directly join batches**
- Enrollment follows an **approval workflow**
- Admins do not belong to a single school — school context is resolved dynamically
- Clean separation of responsibilities using namespaced controllers

---

## 🗂️ Main Features

- Role-based dashboards
- Enrollment approval workflow
- Admin + SchoolAdmin shared access to school-scoped resources
- HTML UI + API support (Good-to-have)
- Secure authentication using Devise

---

## 🔗 Application Flow

1. **Admin**
   - Creates School
   - Creates School Admin

2. **School Admin**
   - Creates Courses & Batches
   - Reviews Student enrollment requests

3. **Student**
   - Requests enrollment in a batch
   - Views classmates after approval

---

## 🧪 Testing & Coverage

- RSpec request and model specs implemented
- Core business logic fully covered
- SimpleCov used for coverage reporting



### 1️⃣ Setup
```bash
bundle install
rails db:create db:migrate db:seed
rails s
Login

URL: http://localhost:3000/users/sign_in

Running test - bundle exec rspec
Coverage report will be available in:

coverage/index.html
