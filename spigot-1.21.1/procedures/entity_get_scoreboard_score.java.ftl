/*@int*/(new Object() {
	public int getScore(String score, Entity _ent) {
		if (_ent instanceof Player _player) {
			org.bukkit.scoreboard.Scoreboard _sc = _player.getScoreboard();
			org.bukkit.scoreboard.Objective _so = _sc.getObjective(score);
			if (_so != null) {
				return _so.getScore(_player.getName()).getScore();
			}
		}
		return 0;
	}
}.getScore(${input$score}, ${input$entity}))