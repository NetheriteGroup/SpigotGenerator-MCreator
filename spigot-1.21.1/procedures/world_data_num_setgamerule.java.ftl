<#if generator.map(field$gamerulesnumber, "gamerules") != "null">
	if (world != null)
		world.setGameRule(${generator.map(field$gamerulesnumber, "gamerules")}, ${opt.toInt(input$gameruleValue)});
</#if>