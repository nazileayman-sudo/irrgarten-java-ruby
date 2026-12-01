# frozen_string_literal: true
require_relative 'dice'

module Irrgarten
  class CombatElement

    attr_reader :effect, :uses

    private_class_method :new

    def initialize(effect, uses)
      @effect = effect
      @uses = uses
    end

    def self.new_default
      new(0.0, 0)
    end

    protected
    def produce_effect
      effect = 0.0

      if @uses > 0
        @uses -= 1
        effect = @effect
      else
        effect
      end
    end

    public
    def discard
      Dice::discard_element(@uses)
    end

    def to_s
      "[#{@effect}, #{@uses}]"
    end

  end
end

