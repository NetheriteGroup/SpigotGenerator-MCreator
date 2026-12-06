{
	Block _block = world.getBlockAt(${opt.toInt(input$x)}, ${opt.toInt(input$y)}, ${opt.toInt(input$z)});
	if (_block.getState() instanceof org.bukkit.block.Container _container) {
		Inventory _inv = _container.getInventory();
		int _slotid = ${opt.toInt(input$slotid)};
		if (_slotid >= 0 && _slotid < _inv.getSize()) {
			_inv.setItem(_slotid, null);
		}
	}
}
