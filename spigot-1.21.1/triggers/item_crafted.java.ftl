<#include "procedures.java.ftl">
public class ${name}Procedure implements Listener {
	@EventHandler public void onItemCrafted(CraftItemEvent event) {
		<#assign dependenciesCode><#compress>
			<@procedureDependenciesCode dependencies, {
			"x": "event.getWhoClicked().getLocation().getX()",
			"y": "event.getWhoClicked().getLocation().getY()",
			"z": "event.getWhoClicked().getLocation().getZ()",
			"world": "event.getWhoClicked().getWorld()",
			"entity": "event.getWhoClicked()",
			"itemstack": "event.getRecipe().getResult()",
			"event": "event"
			}/>
		</#compress></#assign>
		execute(event<#if dependenciesCode?has_content>,</#if>${dependenciesCode});
	}