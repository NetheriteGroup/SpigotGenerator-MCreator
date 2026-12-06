<#include "mcitems.ftl">
{
	ItemStack _ist = ${mappedMCItemToItemStackCode(input$item, 1)};
	if (_ist.getItemMeta() instanceof org.bukkit.inventory.meta.Damageable _dmg) {
		int _nextDamage = _dmg.getDamage() + ${opt.toInt(input$amount)};
		if (_ist.getType().getMaxDurability() > 0 && _nextDamage >= _ist.getType().getMaxDurability()) {
			_ist.setAmount(0);
		} else {
			_dmg.setDamage(Math.max(0, _nextDamage));
			_ist.setItemMeta(_dmg);
		}
	}
}
