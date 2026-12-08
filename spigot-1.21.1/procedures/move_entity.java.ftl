{
	Entity _ent = ${input$entity};
	_ent.teleport(new Location(_ent.getWorld(), ${input$x}, ${input$y}, ${input$z}, _ent.getLocation().getYaw(), _ent.getLocation().getPitch()));
}
