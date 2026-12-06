{
	Block _block = world.getBlockAt(${opt.toInt(input$x)}, ${opt.toInt(input$y)}, ${opt.toInt(input$z)});
	String _prop = ${input$property};
	String _val = ${input$value};
	String _dataStr = _block.getBlockData().getAsString();
	if (_prop != null && _val != null && _dataStr.contains(_prop + "=")) {
		String _updated = _dataStr.replaceFirst("(?<=[\\[,])" + java.util.regex.Pattern.quote(_prop) + "=[^,\\]]+", java.util.regex.Matcher.quoteReplacement(_prop + "=" + _val.toLowerCase(java.util.Locale.ENGLISH)));
		try {
			_block.setBlockData(Bukkit.createBlockData(_updated));
		} catch (IllegalArgumentException ignored) {
		}
	}
}
