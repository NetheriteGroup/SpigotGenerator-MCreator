<#include "mcitems.ftl">
{
	ItemStack _ist = ${mappedMCItemToItemStackCode(input$item, 1)};
	if (_ist.getItemMeta() instanceof org.bukkit.inventory.meta.Damageable _dmg) {
		_dmg.setDamage(Math.max(0, ${opt.toInt(input$amount)}));
		_ist.setItemMeta(_dmg);
	}
}
