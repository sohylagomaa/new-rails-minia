# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
PostEditor.destroy_all
Post.destroy_all
Editor.destroy_all
User.destroy_all

user1 = User.create!(name: "Sohyla Gomaa", email: "sohyla@example.com")
user2 = User.create!(name: "Ahmed Gomaa", email: "ahmed@example.com")

editor1 = Editor.create!(name: "Mohamed Gomaa")
editor2 = Editor.create!(name: "Batool Gomaa")

post1 = Post.create!(title: "Ruby on Rails MVC", content: "Learning scaffolding and associations.", creator: user1)
post2 = Post.create!(title: "Database Design", content: "Manually building M:M join tables.", creator: user2)

post1.editors << editor1
post1.editors << editor2
post2.editors << editor1

puts "Database successfully seeded with #{User.count} Users, #{Editor.count} Editors, and #{Post.count} Posts!"
