<#include "mcitems.ftl">
{
	ItemStack _item = ${mappedMCItemToItemStackCode(input$item, 1)};
	org.bukkit.inventory.meta.ItemMeta _meta = _item.getItemMeta();
	if (_meta != null) {
		_meta.setDisplayName(${input$displayname});
		_item.setItemMeta(_meta);
	}
}