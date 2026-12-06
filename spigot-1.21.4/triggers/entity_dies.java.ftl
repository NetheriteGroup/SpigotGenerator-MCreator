<#include "procedures.java.ftl">
public class ${name}Procedure implements Listener {
	@EventHandler public void onEntityDeath(EntityDeathEvent event) {
		<#assign dependenciesCode><#compress>
			<@procedureDependenciesCode dependencies, {
			"x": "event.getEntity().getLocation().getX()",
			"y": "event.getEntity().getLocation().getY()",
			"z": "event.getEntity().getLocation().getZ()",
			"world": "event.getEntity().getWorld()",
			"entity": "event.getEntity()",
			"sourceentity": "event.getDamageSource().getCausingEntity()",
			"immediatesourceentity": "event.getDamageSource().getDirectEntity()",
			"damagesource": "(event.getEntity().getLastDamageCause() != null ? event.getEntity().getLastDamageCause().getCause() : EntityDamageEvent.DamageCause.CUSTOM)",
			"event": "event"
			}/>
		</#compress></#assign>
		execute(event<#if dependenciesCode?has_content>,</#if>${dependenciesCode});
	}