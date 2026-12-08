if (${input$entity} instanceof Player _player) {
	org.bukkit.scoreboard.Scoreboard _sc = _player.getScoreboard();
	org.bukkit.scoreboard.Objective _so = _sc.getObjective(${input$score});
	if (_so == null)
		_so = _sc.registerNewObjective(${input$score}, org.bukkit.scoreboard.Criteria.DUMMY, ${input$score}, org.bukkit.scoreboard.RenderType.INTEGER);
	_so.getScore(_player.getName()).setScore(${opt.toInt(input$value)});
}