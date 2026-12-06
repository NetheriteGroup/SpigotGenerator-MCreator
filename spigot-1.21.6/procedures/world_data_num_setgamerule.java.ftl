<#if generator.map(field$gamerulesnumber, "gamerules") != "null">
	world.setGameRule(${generator.map(field$gamerulesnumber, "gamerules")}, ${opt.toInt(input$gameruleValue)});
</#if>