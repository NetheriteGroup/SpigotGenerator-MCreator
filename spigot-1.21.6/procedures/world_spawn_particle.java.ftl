{
	Particle _particle = Particle.${generator.map(field$particle, "particles")};
	if (_particle.getDataType() == Void.class) {
		world.spawnParticle(_particle, ${input$x}, ${input$y}, ${input$z}, 1, ${input$xs}, ${input$ys}, ${input$zs}, 0);
	}
}
