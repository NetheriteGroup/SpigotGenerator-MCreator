/*@ItemStack*/(new Object() {
	public ItemStack getItemStack(Block _block, int _slotid) {
		if (_block.getState() instanceof org.bukkit.block.Container _container) {
			Inventory _inv = _container.getInventory();
			if (_slotid >= 0 && _slotid < _inv.getSize()) {
				ItemStack _stack = _inv.getItem(_slotid);
				return _stack != null ? _stack.clone() : new ItemStack(Material.AIR);
			}
		}
		return new ItemStack(Material.AIR);
	}
}.getItemStack(world.getBlockAt(${opt.toInt(input$x)}, ${opt.toInt(input$y)}, ${opt.toInt(input$z)}), ${opt.toInt(input$slotid)}))
