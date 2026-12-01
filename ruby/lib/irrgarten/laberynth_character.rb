# frozen_string_literal: true

module Irrgarten
  class LaberynthCharacter
    attr_reader :name, :intelligence, :strength, :health, :row, :col

    def initialize(name, intelligence, strength, health)
      @name = name
      @intelligence = intelligence
      @strength = strength
      @health = health
      @row = nil
      @col = nil
    end

    # Constructor de copia
    def copia_lc(other)
      @name = other.name
      @intelligence = other.intelligence
      @strength = other.strength
      @health = other.health
      @row = other.row
      @col = other.col
    end


    def dead
      @health == 0
    end


    def got_wounded
      @health -= 1
    end


    def set_pos(row, col)
      @row = row
      @col = col
    end

    # Métodos protegidos
    protected

    def get_intelligence
      @intelligence
    end

    def get_strength
      @strength
    end

    def get_health
      @health
    end

    def set_health(value)
      @health = value
    end

    # to_string
    public

    def to_s
      "Nombre: #{@name}, inteligencia: #{@intelligence}, fuerza: #{@strength}, " \
        "salud: #{@health}, fila: #{@row}, columna: #{@col}"
    end
  end
end
