# frozen_string_literal: true

require_relative '../irrgarten/directions'
require_relative '../irrgarten/weapon'
require_relative '../irrgarten/gamestate'
require_relative '../irrgarten/shield'
require_relative '../irrgarten/dice'
require_relative '../irrgarten/labyrinth'
require_relative '../irrgarten/player'
require_relative '../irrgarten/game'
require_relative '../irrgarten/monster'
require_relative '../irrgarten/orientation'
require_relative '../irrgarten/game_character'
require_relative '../Control/controller'
require_relative '../UI/textUI'
require_relative '../irrgarten/combat_element'




class Main
  def main
    game = Irrgarten::Game.new(2)
    view = UI::TextUI.new
    c=Control::Controller.new(game,view)
    c.play
  end
end


m = Main.new
m.main