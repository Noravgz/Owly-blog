# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# db/seeds.rb

# Créer un utilisateur si tu n'en as pas déjà un
# Si l'utilisateur n'existe pas, crée-le
user = User.first || User.create(email: "vergoznora@gmail.com", password: "123456789")

# Créer 30 articles et les associer à l'utilisateur
30.times do
  article = Article.new(
    title: Faker::Book.title,
    content: Faker::Lorem.paragraph(sentence_count: 20),
    user: user
  )

  if article.save
    puts "Article créé : #{article.title}"
  else
    puts "Erreur lors de la création de l'article : #{article.errors.full_messages.join(", ")}"
  end
end

puts "✅ 30 articles créés avec succès !"
