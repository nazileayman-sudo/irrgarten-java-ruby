# frozen_string_literal: true

module Irrgarten
  class Labyrinth
    #ATRIBUTOS DE CLASE
    @@BLOCK_CHAR = 'X'
    @@EMPTY_CHAR = '-'
    @@MONSTER_CHAR = 'M'
    @@COMBAT_CHAR = 'C'
    @@EXIT_CHAR = 'E'
    @@ROW = 0
    @@COL = 1

    #CONSTRUCTOR Y METODOS DE INSTANCIA
    def initialize(n_rows, n_cols, exit_row, exit_col)
      @n_rows = n_rows
      @n_cols = n_cols
      @exit_row = exit_row
      @exit_col = exit_col

      # atributos de relaciones
      @labyrinth = Array.new(n_rows){Array.new(n_cols, @@EMPTY_CHAR)}  #CREAMOS UN ARRAY laberinto (labyrinth square)
      @labyrinth[exit_row][exit_col] = @@EXIT_CHAR
      @monsters = Array.new(n_rows){Array.new(n_cols, nil)} #CREAMOS UN ARRAY monstruos (monster square)
      @players = Array.new(n_rows){Array.new(n_cols, nil)} #CREAMOS UN ARRAY jugadores (player square)
      
    end

    def have_a_winner
      @players.each do |row_players|
        row_players.each do |player|
          next if player.nil?
          return true if player.row == @exit_row && player.col == @exit_col
        end
      end
      false
    end


    def to_s
      result = ""
      @n_rows.times do |i|
        @n_cols.times do |j|
          result += @labyrinth[i][j].to_s
        end
        result += "\n"
      end
      result
    end

    def add_monster(row, col, monster)
      if pos_ok(row, col) && empty_pos(row, col)
        @labyrinth[row][col] = @@MONSTER_CHAR
        @monsters[row][col] = monster
        monster.set_pos(row, col)
      end
    end

    def pos_ok(row, col)
      row >= 0 && row < @n_rows && col >= 0 && col < @n_cols
    end

    def empty_pos(row, col)
      @labyrinth[row][col] == @@EMPTY_CHAR
    end

    def monster_pos(row, col)
      @labyrinth[row][col] == @@MONSTER_CHAR
    end

    def exit_pos(row, col)
      @labyrinth[row][col] == @@EXIT_CHAR
    end

    def combat_pos(row, col)
      @labyrinth[row][col] == @@COMBAT_CHAR
    end

    def can_step_on(row, col)
      pos_ok(row, col) && (empty_pos(row, col) || monster_pos(row, col) || exit_pos(row, col))
    end

    def update_old_pos(row, col)
      if pos_ok(row, col)
        if combat_pos(row, col)
          @labyrinth[row][col] = @@MONSTER_CHAR
        else
          @labyrinth[row][col] = @@EMPTY_CHAR
        end
      end
    end

    def dir_2_pos(row, col, direction)
      new_row = row
      new_col = col

      case direction
      when Directions::UP
        new_row -= 1
      when Directions::DOWN
        new_row += 1
      when Directions::LEFT
        new_col -= 1
      when Directions::RIGHT
        new_col += 1
      end

      [new_row, new_col]
    end

    def random_empty_pos
      loop do
        pos = Dice.random_pos(@n_cols)
        if empty_pos(pos[0], pos[1])
          return [pos[0], pos[1]]
        end
      end
    end

    def spread_players(players)
      players.each do |p|
        pos = random_empty_pos
        put_player_2D(-1, -1, pos[0], pos[1], p)
      end
    end

    def put_player(direction, player)
      # 1.1
      old_row = player.row

      # 1.2
      old_col = player.col

      # 1.3
      new_pos = dir_2_pos(old_row, old_col, direction)

      # 1.4
      monster = put_player_2D(old_row, old_col, new_pos[0], new_pos[1], player)
    end

    def add_block(orientation, start_row, start_col, length)
      inc_row = -1
      inc_col = -1
      row = -1
      col = -1

      # alt orientation == Orientation::VERTICAL
      if orientation == Orientation::VERTICAL
        inc_row = 1
        inc_col = 0
      else
        inc_row = 0
        inc_col = 1
      end

      row = start_row
      col = start_col

      while pos_ok(row, col) && (empty_pos(row, col)) && (length > 0) do
        # 1.1
        @labyrinth[row][col] = @@BLOCK_CHAR

        length -= 1
        row += inc_row
        col += inc_col
      end
    end

    def put_player_2D(old_row, old_col, row, col, player)
      output = nil

      # opt can_step_on
      if can_step_on(row, col)
        # opt pos_ok
        if pos_ok(row, col)
          # 1.1
          p = @players[old_row][old_col]

          # opt p == player
          if p == player
            # 1.2
            update_old_pos(old_row, old_col)

            # 1.3
            @players[old_row][old_col] = nil
          end
        end

        # 1.4
        monster_pos = monster_pos(row, col)

        # alt monster_pos
        if monster_pos
          # 1.5
          @labyrinth[row][col] = @@COMBAT_CHAR

          # 1.6
          output = @monsters[row][col]
        else
          # 1.7
          number = player.number

          # 1.8
          @labyrinth[row][col] = number
        end

        # 1.9
        @players[row][col] = player

        # 1.10
        player.set_pos(row, col)
      end
      output
    end

    def valid_moves(row, col)
      # 1.1
      output = []

      # opt can_step_now(row + 1, col)
      if can_step_on(row+1, col)
        # 1.2
        output << Directions::DOWN
      end

      # opt can_step_now(row - 1, col)
      if can_step_on(row-1, col)
        # 1.3
        output << Directions::UP
      end

      # opt can_step_now(row, col + 1)
      if can_step_on(row, col+1)
        # 1.2
        output << Directions::RIGHT
      end

      # opt can_step_now(row, col - 1)
      if can_step_on(row, col-1)
        # 1.2
        output << Directions::LEFT
      end

      output
    end
  end
end

