{
	Entity _ent = ${input$entity};
	if (_ent != null) {
		if ((${input$actbar}) && _ent instanceof Player _player) {
			_player.spigot().sendMessage(net.md_5.bungee.api.ChatMessageType.ACTION_BAR, new net.md_5.bungee.api.chat.TextComponent(${input$text}));
		} else {
			_ent.sendMessage(${input$text});
		}
	}
}