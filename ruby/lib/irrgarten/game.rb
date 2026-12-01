# frozen_string_literal: true
require_relative 'orientation'

module Irrgarten
  class Game

    # Atributos accesibles
    attr_reader :players, :monsters, :current_player_i, :current_player, :labyrinth, :log

    # Constantes
    @@MAX_ROUNDS = 10

    # Constructor
    def initialize(nplayers)
      @players = []
      nplayers.times do |i|
        strength = Dice.random_strength
        intelligence = Dice.random_intelligence
        player = Player.new(i, strength, intelligence)
        @players << player
      end

      @monsters = []

      @current_player_i = Dice.who_starts(nplayers)
      @current_player = @players[@current_player_i]

      @labyrinth = Labyrinth.new(10, 10, 5, 5)

      @log = ""

      configure_labyrinth
      @labyrinth.spread_players(@players)

      @labyrinth.add_block(Orientation::VERTICAL, 3, 4, 2)
      @labyrinth.add_block(Orientation::VERTICAL, 2, 1, 4)
      @labyrinth.add_block(Orientation::HORIZONTAL, 5, 5, 3)
      @labyrinth.add_block(Orientation::HORIZONTAL, 3, 4, 2)
    end

    # Métodos públicos
    def finished
      @labyrinth.have_a_winner
    end

    def get_gamestate
      game_state = Gamestate.new(@labyrinth.to_s, @players.to_s, @monsters.to_s, @current_player_i, false, @log)
    end

    def configure_labyrinth
      m1 = Monster.new("M1", Dice.random_intelligence, Dice.random_strength)
      @labyrinth.add_monster(2, 3, m1)
      @monsters << m1

      m2 = Monster.new("M2", Dice.random_intelligence, Dice.random_strength)
      @labyrinth.add_monster(5, 7, m2)
      @monsters << m2

      m3 = Monster.new("M3", Dice.random_intelligence, Dice.random_strength)
      @labyrinth.add_monster(7, 4, m3)
      @monsters << m3
    end

    def next_player
      @current_player_i = (@current_player_i + 1) % @players.size
      @current_player = @players[@current_player_i]
    end

    def log_player_won
      @log += "Player ganó el combate\n"
    end

    def log_monster_won
      @log += "Monster ganó el combate\n"
    end

    def log_resurrected
      @log += "Player revivió\n"
    end

    def log_player_skip_turn
      @log += "Player se saltó su turno\n"
    end

    def log_player_no_orders
      @log += "Player no siguió las ordenes\n"
    end

    def log_no_monster
      @log += "Player se movió a una celda sin monstruo\n\n"
    end

    def log_rounds(rounds, max)
      @log += "#{rounds} rondas de #{max}\n"
    end

    def next_step(preferred_direction)
      @log = ""

      # 1.1
      dead = @current_player.dead

      # alt if !dead
      if !dead
        # 1.2
        direction = actual_direction(preferred_direction)

        # opt direction != preferred_direction
        if direction != preferred_direction
          # 1.3
          log_player_no_orders
        end

        # 1.4
        monster = @labyrinth.put_player(direction, current_player)

        # alt monster == null
        if monster == nil
          # 1.5
          log_no_monster
        else
          # 1.6
          winner = combat(monster)

          # 1.7
          manage_reward(winner)
        end

      else
        # 1.8
        manage_resurrection
      end

      # 1.9
      end_game = finished

      # opt !end_game
      if !end_game
        # 1.10
        next_player
      end

      # 1.11
      end_game
    end

    def actual_direction(preferred_direction)
      # 1.1
      current_row = @current_player.row
      # 1.2
      current_col = @current_player.col

      # 1.3
      valid_moves = @labyrinth.valid_moves(current_row, current_col)

      # 1.4
      output = @current_player.move(preferred_direction,valid_moves)
    end

    def combat(monster)
      rounds = 0
      winner = GameCharacter::PLAYER

      # 1.1
      player_attack = @current_player.attack

      # 1.2
      lose = monster.defend(player_attack)

      # LOOP (!lose) && (rounds < MAX_ROUNDS)
      while !lose && (rounds < @@MAX_ROUNDS)
        winner = GameCharacter::MONSTER
        rounds += 1

        # 1.3
        monster_attack = monster.attack

        # 1.4
        lose = @current_player.defend(monster_attack)

        # opt !lose
        if !lose
          # 1.5
          player_attack = @current_player.attack

          winner = GameCharacter::PLAYER

          # 1.6
          lose = monster.defend(player_attack)
        end
      end

      # 1.7
      log_rounds(rounds, @@MAX_ROUNDS)

      winner
    end

    def manage_reward(winner)
      # alt winner == GameCharacter::PLAYER
      if winner == GameCharacter::PLAYER
        # 1.1
        @current_player.receive_reward

        # 1.2
        log_player_won
      else
        log_monster_won
      end
    end

    def manage_resurrection
      # 1.1
      resurrect = Dice.resurrect_player

      # alt resurrect
      if resurrect
        # 1.2
        @current_player.resurrect

        # 1.3
        log_resurrected
      else
        # 1.3
        log_player_skip_turn
      end
    end
  end
end