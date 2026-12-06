<#include "mcitems.ftl">
if (${input$entity} instanceof Player _player) {
	int _slot = ${opt.toInt(input$slotid)};
	if (_slot >= 0 && _slot < _player.getInventory().getSize()) {
		final ItemStack _setstack = ${mappedMCItemToItemStackCode(input$slotitem, 1)}.clone();
		_setstack.setAmount(${opt.toInt(input$amount)});
		_player.getInventory().setItem(_slot, _setstack);
	}
}