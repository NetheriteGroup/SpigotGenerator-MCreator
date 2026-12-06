{
	Block _block = world.getBlockAt(${opt.toInt(input$x)}, ${opt.toInt(input$y)}, ${opt.toInt(input$z)});
	BlockData _data = _block.getBlockData();
	BlockFace _dir = ${input$direction};
	if (_data instanceof Directional _directional && _directional.getFaces().contains(_dir)) {
		_directional.setFacing(_dir);
		_block.setBlockData(_directional);
	} else if (_data instanceof Orientable _orientable) {
		Axis _axis = (_dir == BlockFace.EAST || _dir == BlockFace.WEST) ? Axis.X : ((_dir == BlockFace.NORTH || _dir == BlockFace.SOUTH) ? Axis.Z : Axis.Y);
		if (_orientable.getAxes().contains(_axis)) {
			_orientable.setAxis(_axis);
			_block.setBlockData(_orientable);
		}
	}
}
