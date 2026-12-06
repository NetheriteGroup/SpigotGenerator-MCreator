<#include "mcitems.ftl">
(new Object() {
	public boolean isEnchantable(ItemStack _item) {
		return _item != null && _item.getType() != Material.AIR && (_item.getType() == Material.BOOK || Registry.ENCHANTMENT.stream().anyMatch(_ench -> _ench.canEnchantItem(_item)));
	}
}.isEnchantable(${mappedMCItemToItemStackCode(input$item, 1)}))