PostEditor.delete_all
Post.delete_all
Editor.delete_all
User.delete_all

u1 = User.create!(name: "Mohamed Tarek", email: "mohamed@example.com")
u2 = User.create!(name: "Ahmed Ali", email: "ahmed@example.com")

e1 = Editor.create!(name: "Mohamed Tarek")
e2 = Editor.create!(name: "Ahmed Ali")

p1 = Post.create!(title: "Ruby on Rails MVC", body: "Deep dive into models and associations", creator: u1)
p2 = Post.create!(title: "Advanced Active Record", body: "How to use has_many through relationships", creator: u2)

PostEditor.create!(post: p1, editor: e1)
PostEditor.create!(post: p1, editor: e2)
PostEditor.create!(post: p2, editor: e1)

puts "Seeds created successfully!"