{
	Entity _ent = ${input$entity};
	Location _dest = new Location(_ent.getWorld(), ${input$x}, ${input$y}, ${input$z}, _ent.getLocation().getYaw(), _ent.getLocation().getPitch());
	_ent.teleport(_dest);
}
