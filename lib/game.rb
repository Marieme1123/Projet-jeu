# lib/game.rb
require_relative 'player'

class Game
  attr_accessor :human_player, :enemies

  def initialize(player_name)
    @human_player = HumanPlayer.new(player_name)
    @enemies = []
    4.times { |i| @enemies << Player.new("Ennemi_#{i+1}") }
  end

  def kill_player(player)
    @enemies.delete(player)
  end

  def is_still_ongoing?
    @human_player.life_points > 0 && !@enemies.empty?
  end

  def show_players
    @human_player.show_state
    puts "Il reste #{@enemies.size} ennemis."
  end

  def menu
    puts "\nQue veux-tu faire ?"
    puts "a - chercher une meilleure arme"
    puts "s - chercher à se soigner"
    puts "\nAttaquer un ennemi :"
    @enemies.each_with_index do |enemy, index|
      print "#{index} - "
      enemy.show_state
    end
  end

  def menu_choice(choice)
    if choice == "a"
      @human_player.search_weapon
    elsif choice == "s"
      @human_player.search_health_pack
    elsif choice.to_i.to_s == choice && choice.to_i < @enemies.size
      enemy = @enemies[choice.to_i]
      @human_player.attacks(enemy)
      kill_player(enemy) if enemy.life_points <= 0
    else
      puts "Choix invalide."
    end
  end

  def enemies_attack
    @enemies.each do |enemy|
      enemy.attacks(@human_player) if enemy.life_points > 0
    end
  end

  def end
    puts "\nLa partie est finie !"
    if @human_player.life_points > 0
      puts "Bravo ! Tu as gagné !"
    else
      puts "Dommage... Tu as perdu !"
    end
  end
end
