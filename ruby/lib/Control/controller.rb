module Control

  class Controller
    def initialize(game,view)
      @game = game
      @view = view
    end

    def play
      end_of_game = false
      while (!end_of_game)
        @view.show_game(@game.get_gamestate)
        direction = @view.next_move 
        end_of_game = @game.next_step(direction)
      end
      gamestate = @game.get_gamestate
      gamestate.winner = true
      @view.show_game(gamestate)
    end
  end # class   
end # module        