# app.rb
require_relative 'lib/player'
require_relative 'lib/game'

puts "---------------------------------"
puts "Bienvenue dans le jeu de combat !"
puts "---------------------------------"
puts "Quel est ton prénom ?"
print "> "
player_name = gets.chomp

my_game = Game.new(player_name)

while my_game.is_still_ongoing?
  my_game.show_players
  my_game.menu
  print "> "
  choice = gets.chomp
  my_game.menu_choice(choice)
  my_game.enemies_attack if my_game.is_still_ongoing?
end

my_game.end

