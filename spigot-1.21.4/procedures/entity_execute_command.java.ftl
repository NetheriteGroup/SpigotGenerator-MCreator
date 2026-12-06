{
	Entity _ent = ${input$entity};
	if (_ent != null) {
		String _cmd = ${input$command};
		if (_cmd.startsWith("/"))
			_cmd = _cmd.substring(1);
		if (_ent instanceof Player _player)
			_player.performCommand(_cmd);
		else
			Bukkit.dispatchCommand(_ent, _cmd);
	}
}