<#include "procedures.java.ftl">
public class ${name}Procedure implements Listener {
	@EventHandler public void onPlayerFishItem(PlayerFishEvent event) {
		if (event.getState() == PlayerFishEvent.State.CAUGHT_FISH) {
			<#assign dependenciesCode><#compress>
				<@procedureDependenciesCode dependencies, {
				"x": "event.getPlayer().getLocation().getX()",
				"y": "event.getPlayer().getLocation().getY()",
				"z": "event.getPlayer().getLocation().getZ()",
				"world": "event.getPlayer().getWorld()",
				"entity": "event.getPlayer()",
				"itemstack": "(event.getCaught() instanceof org.bukkit.entity.Item _caught ? _caught.getItemStack() : new ItemStack(Material.AIR))",
				"event": "event"
				}/>
			</#compress></#assign>
			execute(event<#if dependenciesCode?has_content>,</#if>${dependenciesCode});
		}
	}