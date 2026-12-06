<#include "mcitems.ftl">
if (${input$entity} instanceof Player _player) {
	ItemStack _remstack = ${mappedMCItemToItemStackCode(input$item, 1)}.clone();
	_remstack.setAmount(${opt.toInt(input$amount)});
	_player.getInventory().removeItem(_remstack);
}