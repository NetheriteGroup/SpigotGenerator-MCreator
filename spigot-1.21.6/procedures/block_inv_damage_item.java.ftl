{
	Block _block = world.getBlockAt(${opt.toInt(input$x)}, ${opt.toInt(input$y)}, ${opt.toInt(input$z)});
	if (_block.getState() instanceof org.bukkit.block.Container _container) {
		Inventory _inv = _container.getInventory();
		int _slotid = ${opt.toInt(input$slotid)};
		if (_slotid >= 0 && _slotid < _inv.getSize()) {
			ItemStack _stack = _inv.getItem(_slotid);
			if (_stack != null && _stack.getItemMeta() instanceof org.bukkit.inventory.meta.Damageable _dmg) {
				int _nextDamage = _dmg.getDamage() + ${opt.toInt(input$amount)};
				if (_nextDamage >= _stack.getType().getMaxDurability() && _stack.getType().getMaxDurability() > 0) {
					_inv.setItem(_slotid, null);
				} else {
					_dmg.setDamage(Math.max(0, _nextDamage));
					_stack.setItemMeta(_dmg);
					_inv.setItem(_slotid, _stack);
				}
			}
		}
	}
}
