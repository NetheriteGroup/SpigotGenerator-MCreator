/*@ItemStack*/(new Object() {
	public ItemStack getSlot(int _slot, Entity _ent) {
		if (_ent instanceof Player _player && _slot >= 0 && _slot < _player.getInventory().getSize()) {
			ItemStack _item = _player.getInventory().getItem(_slot);
			return _item != null ? _item : new ItemStack(Material.AIR);
		}
		return new ItemStack(Material.AIR);
	}
}.getSlot(${opt.toInt(input$slotid)}, ${input$entity}))