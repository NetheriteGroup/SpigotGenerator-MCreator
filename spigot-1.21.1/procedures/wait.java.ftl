org.bukkit.Bukkit.getScheduler().runTaskLater(${JavaModName}.plugin, () -> {
	${statement$do}
}, ${opt.toInt(input$ticks)});
