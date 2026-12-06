<#if generator.map(field$gamerulesnumber, "gamerules") != "null">
	(java.util.Objects.requireNonNullElse(world.getGameRuleValue(${generator.map(field$gamerulesnumber, "gamerules")}), 0))
<#else>
	(0)
</#if>