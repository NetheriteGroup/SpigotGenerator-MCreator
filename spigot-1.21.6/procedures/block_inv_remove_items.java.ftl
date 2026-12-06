{
	Block _block = world.getBlockAt(${opt.toInt(input$x)}, ${opt.toInt(input$y)}, ${opt.toInt(input$z)});
	if (_block.getState() instanceof org.bukkit.block.Container _container) {
		Inventory _inv = _container.getInventory();
		int _slotid = ${opt.toInt(input$slotid)};
		if (_slotid >= 0 && _slotid < _inv.getSize()) {
			ItemStack _stack = _inv.getItem(_slotid);
			if (_stack != null && _stack.getType() != Material.AIR) {
				int _newAmt = _stack.getAmount() - ${opt.toInt(input$amount)};
				if (_newAmt <= 0) {
					_inv.setItem(_slotid, null);
				} else {
					_stack.setAmount(_newAmt);
					_inv.setItem(_slotid, _stack);
				}
			}
		}
	}
}
