<#include "mcelements.ftl">
/*@ItemStack*/(new Object() {
	public ItemStack getArmor(Entity _ent, EquipmentSlot _slot) {
		if (_ent instanceof LivingEntity _livEnt && _livEnt.getEquipment() != null) {
			ItemStack _item = _livEnt.getEquipment().getItem(_slot);
			return _item != null ? _item : new ItemStack(Material.AIR);
		}
		return new ItemStack(Material.AIR);
	}
}.getArmor(${input$entity}, ${toArmorSlot(input$slotid)}))