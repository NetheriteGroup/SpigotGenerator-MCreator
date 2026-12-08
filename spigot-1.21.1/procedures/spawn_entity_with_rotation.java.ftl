<#assign entity = generator.map(field$entity, "entities")!"null">
<#if entity != "null" && !entity?contains(":")>
	if (world != null)
		world.spawnEntity(new Location(world, ${input$x}, ${input$y}, ${input$z}, (float) (${input$yaw}), (float) (${input$pitch})), org.bukkit.entity.EntityType.${entity?replace("minecraft:", "")?upper_case});
</#if>