#encoding:utf-8

require_relative 'weapon'
require_relative 'shield'
require_relative 'dice'
require_relative 'gamestate'
require_relative 'directions'
require_relative 'orientation'
require_relative 'game_character'

module Irrgarten
  class TestP1

    def main
      puts "=== Pruebas de enumerados ==="
      puts "Direcciones: #{Directions::LEFT}, #{Directions::RIGHT}, #{Directions::UP}, #{Directions::DOWN}"
      puts "Orientaciones: #{Orientation::VERTICAL}, #{Orientation::HORIZONTAL}"
      puts "Personajes: #{GameCharacter::PLAYER}, #{GameCharacter::MONSTER}"

      puts "\n=== Pruebas de Weapon ==="
      w1 = Weapon.new(2.0, 5)
      w2 = Weapon.new(1.5, 0)
      puts "w1: #{w1.to_s}"
      puts "w2: #{w2.to_s}"
      puts "w1 attack: #{w1.attack}"
      puts "w1 tras atacar: #{w1.to_s}"
      puts "w2 attack (sin usos): #{w2.attack}"
      puts "¿Descartar w1? #{w1.discard}"
      puts "¿Descartar w2? #{w2.discard}"

      puts "\n=== Pruebas de Shield ==="
      s1 = Shield.new(3.0, 4)
      s2 = Shield.new(1.0, 0)
      puts "s1: #{s1.to_s}"
      puts "s2: #{s2.to_s}"
      puts "s1 protect: #{s1.protect}"
      puts "s1 tras proteger: #{s1.to_s}"
      puts "s2 protect (sin usos): #{s2.protect}"
      puts "¿Descartar s1? #{s1.discard}"
      puts "¿Descartar s2? #{s2.discard}"

      puts "\n=== Pruebas de Dice ==="
      n_pruebas = 100
      resurrect_count = 0
      for i in 0...n_pruebas do
        if Dice.resurrect_player
          resurrect_count += 1
        end
      end

      puts "Probabilidad práctica de resurrección (~30% esperado): #{(resurrect_count.to_f / n_pruebas * 100).round(2)}%"

      puts "Posición aleatoria (máx 10): #{Dice.random_pos(10)}"
      puts "Jugador inicial (4 jugadores): #{Dice.who_starts(4)}"
      puts "Inteligencia aleatoria: #{Dice.random_intelligence}"
      puts "Fuerza aleatoria: #{Dice.random_strength}"
      puts "Recompensa armas: #{Dice.weapons_reward}"
      puts "Recompensa escudos: #{Dice.shields_reward}"
      puts "Recompensa salud: #{Dice.health_reward}"
      puts "Potencia de arma: #{Dice.weapon_power}"
      puts "Potencia de escudo: #{Dice.shield_power}"
      puts "Usos restantes: #{Dice.uses_left}"
      puts "Intensidad con competencia 5.0: #{Dice.intensity(5.0)}"
      puts "¿Descartar elemento con 3 usos? #{Dice.discard_element(3)}"
      puts "¿Descartar elemento sin usos? #{Dice.discard_element(0)}"

      puts "\n=== Prueba de GameState ==="
      gs = Gamestate.new("Lab1", "P1,P2", "M1,M2", 0, false, "Inicio del juego")
      puts "Labyrinth: #{gs.labyrinth}"
      puts "Players: #{gs.players}"
      puts "Monsters: #{gs.monsters}"
      puts "Current Player: #{gs.current_player}"
      puts "Winner?: #{gs.winner}"
      puts "Log: #{gs.log}"

      puts "\n=== Fin de las pruebas ==="
    end

  end
end

# Ejecutar el main automáticamente al correr el archivo
Irrgarten::TestP1.main
