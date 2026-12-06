{
	Particle _particle = Particle.${generator.map(field$particle, "particles")};
	if (_particle.getDataType() == Void.class) {
		world.spawnParticle(_particle, ${input$x}, ${input$y}, ${input$z}, ${opt.toInt(input$count)}, ${input$dx}, ${input$dy}, ${input$dz}, ${input$speed});
	}
}
