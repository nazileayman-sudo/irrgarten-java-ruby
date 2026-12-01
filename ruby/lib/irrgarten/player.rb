require_relative 'weapon'
require_relative 'shield'
require_relative 'combat_element'
require_relative 'laberynth_character'

module Irrgarten
  class Player < LaberynthCharacter
    @@max_weapons = 2
    @@max_shields = 3
    @@initial_health = 10
    @@hits2lose = 3

    def initialize(number, intelligence, strength)
      super("Player#" + number.to_s, intelligence, strength, @@initial_health)
      @number = number.to_s
      @consecutive_hits = 0
      @weapons = Array.new
      @shields = Array.new
    end

    def copia(other)
      copia_lc(other)

      @number = other.number
      @consecutive_hits = other.consecutive_hits

      # Copia profuncda de weapon y shield
      @weapons = other.weapons.map { |w| Weapon.new(w.effect, w.uses) }
      @shields = other.shields.map { |s| Shield.new(s.effect, s.uses) }
    end


    def resurrect
      @weapons = Array.new
      @shields = Array.new
      @health = @@initial_health
      @consecutive_hits = 0
    end

    def set_pos(row, col)
      super(row, col)
    end

    def dead
      super
    end

    def attack
      @strength + sum_weapons
    end


    def sum_weapons
      sum = 0.0
      @weapons.each do |w|
        sum += w.attack
      end
      sum
    end

    def defend(received_attack)
      manage_hit(received_attack)
    end

    def to_s
      "Player{name='#{@name}', row=#{@row}, col=#{@col}, health=#{@health}, " \
        "strength=#{@strength}, intelligence=#{@intelligence}, " \
        "consecutiveHits=#{@consecutive_hits}, weapons=#{@weapons}, shields=#{@shields}}"
    end

    def new_weapon
      weapon = Weapon.new(Dice.weapon_power, Dice.uses_left)
      @weapons << weapon
      weapon
    end

    def new_shield
      shield = Shield.new(Dice.shield_power, Dice.uses_left)
      @shields << shield
      shield
    end
    def sum_shields
      sum = 0.0
      @shields.each do |s|
        sum += s.protect
      end
      sum
    end

    def defensive_energy
      @intelligence + sum_shields
    end

    def reset_hits
      @consecutive_hits = 0
    end

    def got_wounded
      @health -= 1
    end

    def inc_consecutive_hits
      @consecutive_hits += 1
    end

    def move(direction, valid_moves)
      size = valid_moves.size
      contained = valid_moves.include?(direction)
      if size > 0 && !contained
        direction = valid_moves[0]
      end
      direction
    end

    def receive_reward
      w_reward = Dice.weapons_reward
      s_reward = Dice.shields_reward

      w_reward.times do
        wnew = new_weapon
        receive_weapon(wnew)
      end

      s_reward.times do
        snew = new_shield
        receive_shield(snew)
      end

      extra_health = Dice.health_reward
      @health += extra_health
    end


    def receive_weapon(w)
      p @weapons
      @weapons.reverse_each do |wi|
        discard = wi.discard
        if discard
          @weapons.delete(wi)
        end
      end

      size = @weapons.size
      if size < @@max_weapons
        @weapons << w
      end
    end


    def receive_shield(s)
      p @shields
      @shields.reverse_each do |si|
        discard = si.discard
        if discard
          @shields.delete(si)
        end
      end

      size = @shields.size
      if size < @@max_shields
        @shields << s
      end
    end


    def manage_hit(received_attack)
      defense = defensive_energy

      if defense < received_attack
        got_wounded
        inc_consecutive_hits
      else
        reset_hits
      end

      if @consecutive_hits == @@hits2lose || dead
        reset_hits
        lose = true
      else
        lose = false
      end

      lose
    end

    private :receive_weapon, :receive_shield, :new_weapon, :new_shield,
            :sum_weapons, :sum_shields, :defensive_energy, :manage_hit,
            :reset_hits, :got_wounded, :inc_consecutive_hits

    attr_reader :number, :col, :row, :intelligence, :strength, :shields, :weapons, :consecutive_hits
  end
end
