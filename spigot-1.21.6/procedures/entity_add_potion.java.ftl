if (${input$entity} instanceof LivingEntity _entity)
	_entity.addPotionEffect(new PotionEffect(${generator.map(field$potion, "effects")}, ${opt.toInt(input$duration)}, ${opt.toInt(input$level)}));