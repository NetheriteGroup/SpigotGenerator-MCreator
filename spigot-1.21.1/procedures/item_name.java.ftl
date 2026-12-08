<#include "mcitems.ftl">(new Object() {
	public String getName(ItemStack _stack) {
		if (_stack == null || _stack.getType() == Material.AIR)
			return "";
		if (_stack.hasItemMeta() && _stack.getItemMeta().hasDisplayName())
			return _stack.getItemMeta().getDisplayName();
		return _stack.getType().name();
	}
}.getName(${mappedMCItemToItemStackCode(input$item, 1)}))