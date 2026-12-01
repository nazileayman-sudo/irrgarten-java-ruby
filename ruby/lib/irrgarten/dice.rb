# frozen_string_literal: true

module Irrgarten
  class Dice
    #Atributos de Clase
    @@MAX_USES = 5                #usos maximos armas y escudos
    @@MAX_INTELLIGENCE = 10.0     #valor maximo inteligencia monstruos y jugador
    @@MAX_STRENGTH = 10.0         #valor maximo fuerza monstruos y jugador
    @@RESURRECT_PROB = 0.3        #probabilidad de que el jugador sea resucitado cada turno
    @@WEAPONS_REWARD = 2          #maximas armas recibidas al ganar combate
    @@SHIELDS_REWARD = 3          #maximas escudos recibidos al ganar combate
    @@HEALTH_REWARD = 5           #maximas unidades de salud recibidas al ganar combate
    @@MAX_ATTACK = 3              #potencia maxima armas
    @@MAX_SHIELD = 2              #potencia maxima escudos

    @@generator = Random.new      #objeto de la clase random

    #METODOS DE CLASE
    def self.random_intelligence     #devuelve un valor aleatorio de inteligencia
      inteligencia = @@generator.rand(0.0 .. @@MAX_INTELLIGENCE)
    end

    def self.random_strength     #devuelve un valor aleatorio de fuerza
      fuerza = @@generator.rand(0.0 .. @@MAX_STRENGTH)
    end

    def self.random_pos (max)     #devuelve un numero de filas y columnas
      fila = @@generator.rand(0 .. max-1)
      columna = @@generator.rand(0 .. max-1)

      pos = []
      pos << fila
      pos << columna

      return pos
    end

    def self.who_starts (nplayers)     #Indice del jugador que comenzara la partida
      primero = @@generator.rand(0 ... nplayers)
    end

    def self.resurrect_player()     #Indica si el jugador muerto debe resucitar o no
      if (@@generator.rand(0.0 .. 1.0) < 0.3) # generador es una instancia de Random
         return true
      else
        return false
      end
    end

    def self.weapons_reward()  #Indica la cantidad de armas que obtendra el jugador por ganar el combate
      num_armas = @@generator.rand(0 .. @@WEAPONS_REWARD)
    end

    def self.shields_reward()  #Indica la cantidad de escudos que obtendra el jugador por ganar el combate
      num_escudos = @@generator.rand(0 .. @@SHIELDS_REWARD)
    end

    def self.health_reward() #Indica la cantidad de puntos de salud que obtendra el jugador por ganar el combate
      num_vidas = @@generator.rand(0 .. @@HEALTH_REWARD)
    end

    def self.weapon_power()  #Indica el poder que tendra el arma
      poder_arma = @@generator.rand(0.0 ... @@MAX_ATTACK)
    end

    def self.shield_power()  #Indica el poder que tendra el escudo
      poder_escudo = @@generator.rand(0.0 ... @@MAX_SHIELD)
    end

    def self.uses_left()   #Indica el numero de usos a asignar a un arma o escudo
      usos_restantes = @@generator.rand(0 .. @@MAX_USES)
    end

    def self.intensity (competence)  #Indica el nivel de competencia aplicada
      intensidad = @@generator.rand(0.0 ... competence)
    end

    def self.discard_element (uses_left)   #Descarta el arma/escudo mas cercano al numero de usos maximo
      probabilidad = 1.0 - (uses_left/@@MAX_USES)
      if @@generator.rand < probabilidad
        true
      else
        false
      end
    end

  end
end