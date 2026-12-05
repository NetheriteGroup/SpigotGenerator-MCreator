<#if generator.map(field$gamerulesnumber, "gamerules") != "null">
	(world.getGameRuleValue(${generator.map(field$gamerulesnumber, "gamerules")}))
<#else>
	0
</#if>