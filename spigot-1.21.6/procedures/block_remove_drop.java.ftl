{
	Block _block = world.getBlockAt(${opt.toInt(input$x)}, ${opt.toInt(input$y)}, ${opt.toInt(input$z)});
	Location _dropLoc = new Location(world, ${input$x2}, ${input$y2}, ${input$z2});
	for (ItemStack _drop : _block.getDrops()) {
		if (_drop != null && _drop.getType() != Material.AIR)
			world.dropItemNaturally(_dropLoc, _drop);
	}
	_block.setType(Material.AIR);
}
