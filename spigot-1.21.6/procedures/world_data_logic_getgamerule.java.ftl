<#if generator.map(field$gamerulesboolean, "gamerules") != "null">
	(Boolean.TRUE.equals(world.getGameRuleValue(${generator.map(field$gamerulesboolean, "gamerules")})))
<#else>
	(false)
</#if>