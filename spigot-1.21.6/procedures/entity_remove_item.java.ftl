<#include "mcitems.ftl">
if (${input$entity} instanceof Player _player) {
	ItemStack _stktoremove = ${mappedMCItemToItemStackCode(input$item, 1)}.clone();
	_stktoremove.setAmount(${opt.toInt(input$amount)});
	_player.getInventory().removeItem(_stktoremove);
}