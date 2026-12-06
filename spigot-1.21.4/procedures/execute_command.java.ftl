{
	String _cmd = ${input$command};
	if (_cmd.startsWith("/"))
		_cmd = _cmd.substring(1);
	Bukkit.dispatchCommand(Bukkit.getConsoleSender(), _cmd);
}