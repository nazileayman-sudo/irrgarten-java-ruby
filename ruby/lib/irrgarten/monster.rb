# frozen_string_literal: true

module Irrgarten
  class Monster < LaberynthCharacter

    @@INITIAL_HEALTH = 5

    # Atributos accesibles (getters)
    attr_reader :row, :col, :health, :strength, :intelligence

    # Constructor
    def initialize(name, intelligence, strength)
      @name = name
      @intelligence = intelligence
      @health = @@INITIAL_HEALTH
      @strength = strength
      # Inicializa fuera del laberinto
      @row = -1
      @col = -1
    end

    # Métodos
    def dead
      @health <= 0
    end

    def attack
      Dice.intensity(@strength)
    end

    def set_pos(row, col)
      @row = row
      @col = col
    end

    def got_wounded
      @health -= 1
    end

    def defend(received_attack)
      is_dead = dead

      if !is_dead
        defensive_energy = Dice.intensity(@strength)

        if defensive_energy < received_attack
          got_wounded
          is_dead = dead
        end
      end

      is_dead
    end

    def to_s
      "Monster{row=#{@row}, col=#{@col}, health=#{@health}, strength=#{@strength}}"
    end
  end
end