# frozen_string_literal: true

module Irrgarten
  class Gamestate
    #ATTR_ACCESSORs
    attr_accessor :labyrinth, :players, :monsters, :current_player, :winner, :log

    #CONSTRUCTOR
    def initialize(labyrinth, players, monsters, current_player, winner, log)
      @labyrinth = labyrinth
      @players = players
      @monsters = monsters
      @current_player = current_player
      @winner = winner
      @log = log
    end

  end
end