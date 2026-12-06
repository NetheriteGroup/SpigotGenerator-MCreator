<#include "mcitems.ftl">
{
	ItemStack _ist = ${mappedMCItemToItemStackCode(input$item, 1)};
	ItemMeta _meta = _ist.getItemMeta();
	if (_meta != null) {
		_meta.setDisplayName(${input$displayname});
		_ist.setItemMeta(_meta);
	}
}