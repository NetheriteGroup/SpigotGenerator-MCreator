<#include "procedures.java.ftl">
public class ${name}Procedure implements Listener {
	@EventHandler public void onBonemealUsed(BlockFertilizeEvent event) {
		<#assign dependenciesCode><#compress>
			<@procedureDependenciesCode dependencies, {
			"x": "event.getBlock().getLocation().getX()",
			"y": "event.getBlock().getLocation().getY()",
			"z": "event.getBlock().getLocation().getZ()",
			"world": "event.getBlock().getWorld()",
			"entity": "event.getPlayer()",
			"itemstack": "(event.getPlayer() != null ? event.getPlayer().getInventory().getItemInMainHand() : new ItemStack(Material.BONE_MEAL))",
			"blockstate": "event.getBlock().getState()",
			"event": "event"
			}/>
		</#compress></#assign>
		execute(event<#if dependenciesCode?has_content>,</#if>${dependenciesCode});
	}