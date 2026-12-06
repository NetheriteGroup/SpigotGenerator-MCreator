<#include "mcelements.ftl">
<#include "mcitems.ftl">
if (${input$entity} instanceof HumanEntity _entArmor) {
	_entArmor.getInventory().setItem(${toArmorSlot(input$slotid)}, ${mappedMCItemToItemStackCode(input$item, 1)}.clone());
}
