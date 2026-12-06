(new Object() {
	public BlockFace getDirection(Block _b) {
		BlockData _d = _b.getBlockData();
		if (_d instanceof Directional _dir)
			return _dir.getFacing();
		if (_d instanceof Orientable _ori)
			return _ori.getAxis() == Axis.X ? BlockFace.EAST : (_ori.getAxis() == Axis.Z ? BlockFace.SOUTH : BlockFace.UP);
		return BlockFace.NORTH;
	}
}.getDirection(world.getBlockAt(${opt.toInt(input$x)}, ${opt.toInt(input$y)}, ${opt.toInt(input$z)})))
