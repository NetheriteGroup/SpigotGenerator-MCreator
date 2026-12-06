if (${input$entity} instanceof Player _player) {
	_player.setDisplayName(${input$displayname});
} else if (${input$entity} != null) {
	${input$entity}.setCustomName(${input$displayname});
	${input$entity}.setCustomNameVisible(true);
}
