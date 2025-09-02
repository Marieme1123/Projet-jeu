# lib/player.rb

class Player
  attr_accessor :name, :life_points

  def initialize(name)
    @name = name
    @life_points = 10
  end

  def show_state
    puts "#{@name} a #{@life_points} points de vie."
  end

  def gets_damage(damage)
    @life_points -= damage
    puts "#{@name} est mort !" if @life_points <= 0
  end

  def attacks(player)
    damage = compute_damage
    puts "#{@name} attaque #{player.name} et lui inflige #{damage} points de dégâts."
    player.gets_damage(damage)
  end

  def compute_damage
    rand(1..6)
  end
end

# Joueur humain
class HumanPlayer < Player
  attr_accessor :weapon_level

  def initialize(name)
    super(name)
    @life_points = 100
    @weapon_level = 1
  end

  def show_state
    puts "#{@name} a #{@life_points} points de vie et une arme de niveau #{@weapon_level}."
  end

  def compute_damage
    rand(1..6) * @weapon_level
  end

  def search_weapon
    new_weapon = rand(1..6)
    puts "Tu as trouvé une arme de niveau #{new_weapon}."
    if new_weapon > @weapon_level
      @weapon_level = new_weapon
      puts "Youhou ! Elle est meilleure, tu la prends."
    else
      puts "Elle n'est pas mieux que ton arme actuelle."
    end
  end

  def search_health_pack
    dice = rand(1..6)
    case dice
    when 1
      puts "Tu n'as rien trouvé..."
    when 2..5
      @life_points += 50
      @life_points = 100 if @life_points > 100
      puts "Bravo, tu as trouvé un pack de +50 points de vie !"
    when 6
      @life_points += 80
      @life_points = 100 if @life_points > 100
      puts "Waouh, tu as trouvé un pack de +80 points de vie !"
    end
  end
end

