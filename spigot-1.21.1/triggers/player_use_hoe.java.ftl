<#include "procedures.java.ftl">
public class ${name}Procedure implements Listener {
	@EventHandler public void onPlayerUseHoe(PlayerInteractEvent event) {
		if (event.getAction() == org.bukkit.event.block.Action.RIGHT_CLICK_BLOCK && event.getClickedBlock() != null && event.getItem() != null && event.getItem().getType().name().endsWith("_HOE")) {
			<#assign dependenciesCode><#compress>
				<@procedureDependenciesCode dependencies, {
				"x": "event.getClickedBlock().getLocation().getX()",
				"y": "event.getClickedBlock().getLocation().getY()",
				"z": "event.getClickedBlock().getLocation().getZ()",
				"world": "event.getClickedBlock().getWorld()",
				"entity": "event.getPlayer()",
				"blockstate": "event.getClickedBlock().getState()",
				"itemstack": "event.getItem()",
				"event": "event"
				}/>
			</#compress></#assign>
			execute(event<#if dependenciesCode?has_content>,</#if>${dependenciesCode});
		}
	}