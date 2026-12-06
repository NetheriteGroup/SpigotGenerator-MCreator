{
	double _r = (${input$range}) / 2.0;
	for (Entity entityiterator : new ArrayList<>(world.getNearbyEntities(new Location(world, ${input$x}, ${input$y}, ${input$z}), _r, _r, _r))) {
		${statement$foreach}
	}
}
