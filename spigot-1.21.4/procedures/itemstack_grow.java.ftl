<#include "mcitems.ftl">
{
	ItemStack _item = ${mappedMCItemToItemStackCode(input$item, 1)};
	_item.setAmount(_item.getAmount() + ${opt.toInt(input$amount)});
}