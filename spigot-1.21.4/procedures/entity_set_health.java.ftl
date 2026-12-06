if (${input$entity} instanceof LivingEntity _entity) {
	double _max = _entity.getAttribute(Attribute.MAX_HEALTH) != null ? _entity.getAttribute(Attribute.MAX_HEALTH).getValue() : 20.0;
	_entity.setHealth(Math.max(0.0, Math.min(_max, ${input$health})));
}