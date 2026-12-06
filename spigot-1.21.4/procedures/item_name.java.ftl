<#include "mcitems.ftl">
(new Object() {
	public String getDisplayName(ItemStack _item) {
		if (_item == null || _item.getType() == Material.AIR)
			return "";
		return (_item.hasItemMeta() && _item.getItemMeta().hasDisplayName()) ? _item.getItemMeta().getDisplayName() : _item.getType().name();
	}
}.getDisplayName(${mappedMCItemToItemStackCode(input$item, 1)}))