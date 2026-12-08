if (${input$entity} instanceof Player _player)
	_player.setGameMode(org.bukkit.GameMode.${generator.map(field$gamemode, "gamemodes")});