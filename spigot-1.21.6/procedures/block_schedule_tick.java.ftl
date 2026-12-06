${JavaModName}.server.getScheduler().runTaskLater(${JavaModName}.plugin, () -> {
	world.getBlockAt(${opt.toInt(input$x)}, ${opt.toInt(input$y)}, ${opt.toInt(input$z)}).getState().update(true, true);
}, Math.max(1L, (long) (${input$ticks})));
