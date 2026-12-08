<#include "mcitems.ftl">(new Object() {
	public boolean isEnchantable(ItemStack _stack) {
		return _stack != null && (_stack.getType() == Material.BOOK || org.bukkit.Registry.ENCHANTMENT.stream().anyMatch(_e -> _e.canEnchantItem(_stack)));
	}
}.isEnchantable(${mappedMCItemToItemStackCode(input$item, 1)}))