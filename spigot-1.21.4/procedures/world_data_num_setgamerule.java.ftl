<#if generator.map(field$gamerulesnumber, "gamerules") != "null">
	if (world instanceof World _world)
		_world.setGameRule(${generator.map(field$gamerulesnumber, "gamerules")}, ${opt.toInt(input$gameruleValue)});
</#if>