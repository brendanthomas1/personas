class PersonaConstraint
  def initialize(persona)
    @persona = persona
  end

  def matches?(request)
    user = request.env["warden"].user
    @persona == user&.persona
  end
end
