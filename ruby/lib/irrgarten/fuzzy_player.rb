# frozen_string_literal: true

module Irrgarten
  class FuzzyPlayer < Player
    def initialize(other_player)
      super(other_player.number, other_player.intelligence, other_player.strength)
      copia(other_player)  # Copia estado completo del Player
    end

    def move(direction, valid_moves)
      super(direction, valid_moves)
    end

    def attack
      super
    end

    protected
    def defensive_energy
      super
    end

    # to_s: añade prefijo Fuzzy
    public
    def to_s
      "Fuzzy " + super
    end
  end
end

