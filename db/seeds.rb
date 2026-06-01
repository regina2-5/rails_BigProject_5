Comment.destroy_all
Gossip.destroy_all
User.destroy_all

user1 = User.create!(
  first_name: "Mira",
  last_name: "Doe",
  description: "Curieuse de nature",
  email: "mira@test.com",
  age: 22,
  password: "password",
  password_confirmation: "password"
)

user2 = User.create!(
  first_name: "Karl",
  last_name: "Smith",
  description: "Grand commère",
  email: "karl@test.com",
  age: 25,
  password: "password",
  password_confirmation: "password"
)

gossip1 = Gossip.create!(
  title: "Premier potin",
  content: "Rails est génial",
  user: user1
)

gossip2 = Gossip.create!(
  title: "Deuxième potin",
  content: "Sinatra était cool",
  user: user2
)

Comment.create!(
  content: "Excellent potin",
  user: user1,
  gossip: gossip2
)

Like.create!(user: user1, gossip: gossip2)
