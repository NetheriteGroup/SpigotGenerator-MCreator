if (${input$entity} instanceof Player _player) {
	if (${input$condition})
		_player.setAllowFlight(true);
	_player.setFlying(${input$condition});
}