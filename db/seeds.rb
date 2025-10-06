# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Create sample quest tasks
Task.find_or_create_by!(title: "Master the Rails Framework") do |task|
  task.description = "Complete the Rails tutorial and build your first web application to prove your worth as a developer"
  task.completed = false
end

Task.find_or_create_by!(title: "Conquer the GitHub Repository") do |task|
  task.description = "Establish your digital kingdom by creating a GitHub repository and pushing your code to the cloud"
  task.completed = false
end

Task.find_or_create_by!(title: "Deploy to the Digital Realm") do |task|
  task.description = "Launch your application into the production environment and make it live for all to see"
  task.completed = true
end

Task.find_or_create_by!(title: "Craft the Sacred Documentation") do |task|
  task.description = "Write comprehensive documentation that will guide future adventurers through your code"
  task.completed = false
end

Task.find_or_create_by!(title: "Implement the Authentication Shield") do |task|
  task.description = "Build a secure fortress with user registration, login, and authentication to protect your realm"
  task.completed = false
end

Task.find_or_create_by!(title: "Design the Ultimate User Interface") do |task|
  task.description = "Create a beautiful and intuitive interface that will enchant all who visit your application"
  task.completed = false
end

Task.find_or_create_by!(title: "Optimize Performance Like a Speed Demon") do |task|
  task.description = "Make your application lightning fast by optimizing database queries and reducing load times"
  task.completed = false
end

Task.find_or_create_by!(title: "Write Tests to Ensure Victory") do |task|
  task.description = "Create comprehensive test suites to ensure your code is battle-ready and bug-free"
  task.completed = false
end
