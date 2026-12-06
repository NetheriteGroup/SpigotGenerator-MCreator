${JavaModName}.server.getScheduler().runTaskLater(${JavaModName}.plugin, () -> {
	${statement$do}
}, Math.max(1L, (long) (${input$ticks})));
