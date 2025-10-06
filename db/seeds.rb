# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Create sample tasks
Task.find_or_create_by!(title: "Learn Ruby on Rails") do |task|
  task.description = "Complete the Rails tutorial and build a sample application"
  task.completed = false
end

Task.find_or_create_by!(title: "Setup GitHub Repository") do |task|
  task.description = "Create a new GitHub repository and push the Rails application code"
  task.completed = false
end

Task.find_or_create_by!(title: "Deploy to Production") do |task|
  task.description = "Deploy the Rails application to a production environment like Heroku"
  task.completed = true
end

Task.find_or_create_by!(title: "Write Documentation") do |task|
  task.description = "Create comprehensive README and API documentation for the project"
  task.completed = false
end

Task.find_or_create_by!(title: "Add User Authentication") do |task|
  task.description = "Implement user registration, login, and authentication features"
  task.completed = false
end
