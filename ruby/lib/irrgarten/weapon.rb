# frozen_string_literal: true
require_relative 'combat_element'

module Irrgarten
  class Weapon < CombatElement

    #attr_accessor :power, :uses
    #ATRIBUTOS DE CLASE
    #@@NUM_WEAPONS = 0

    public_class_method :new


    def self.new_defecto
      new(0.0, 0)
    end

    #METODOS PUBLICOS
    public

    #METODO ATACAR
    def attack
      produce_effect
    end

    #METODO TO_STRING
    def to_s
      "W" + super
    end

  end
end