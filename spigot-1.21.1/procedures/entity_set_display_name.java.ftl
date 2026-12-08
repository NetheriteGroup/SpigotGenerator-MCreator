if (${input$entity} instanceof Player _player) {
	_player.setDisplayName(${input$displayname});
} else {
	${input$entity}.setCustomName(${input$displayname});
	${input$entity}.setCustomNameVisible(true);
}
