module PersonaRoutes
  def persona_scope(persona, &block)
    constraints PersonaConstraint.new(persona) do
      scope module: persona.pluralize, &block
    end
  end
end
