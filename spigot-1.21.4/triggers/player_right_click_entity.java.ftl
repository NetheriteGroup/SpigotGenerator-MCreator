<#include "procedures.java.ftl">
public class ${name}Procedure implements Listener {
	@EventHandler public void onPlayerInteractEntity(PlayerInteractEntityEvent event) {
		<#assign dependenciesCode><#compress>
			<@procedureDependenciesCode dependencies, {
			"x": "event.getRightClicked().getLocation().getX()",
			"y": "event.getRightClicked().getLocation().getY()",
			"z": "event.getRightClicked().getLocation().getZ()",
			"world": "event.getPlayer().getWorld()",
			"entity": "event.getRightClicked()",
			"sourceentity": "event.getPlayer()",
			"event": "event"
			}/>
		</#compress></#assign>
		execute(event<#if dependenciesCode?has_content>,</#if>${dependenciesCode});
	}