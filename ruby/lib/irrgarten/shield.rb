# frozen_string_literal: true
require_relative 'combat_element'

module Irrgarten
  class Shield < CombatElement

    #attr_accessor :protection, :uses

    public_class_method :new

    def self.new_defecto
      new(0.0, 0)
    end

    #METODOS PUBLICOS
    public

    #METODO DEFENDER
    def protect
      produce_effect
    end

    #METODO TO_STRING
    def to_s
      "W" + super
    end
  end
end



