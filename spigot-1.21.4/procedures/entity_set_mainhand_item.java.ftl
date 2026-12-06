<#include "mcitems.ftl">
if (${input$entity} instanceof LivingEntity _entity && _entity.getEquipment() != null) {
	ItemStack _setstack = ${mappedMCItemToItemStackCode(input$item, 1)}.clone();
	_setstack.setAmount(${opt.toInt(input$amount)});
	_entity.getEquipment().setItemInMainHand(_setstack);
}