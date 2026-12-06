{
	Block _block = world.getBlockAt(${opt.toInt(input$x)}, ${opt.toInt(input$y)}, ${opt.toInt(input$z)});
	String _tag = ${input$tagName};
	if (_tag != null && _block.getState() instanceof TileState _tile) {
		NamespacedKey _key = new NamespacedKey(${JavaModName}.plugin, _tag.toLowerCase(java.util.Locale.ENGLISH).replaceAll("[^a-z0-9/._-]", "_"));
		_tile.getPersistentDataContainer().set(_key, PersistentDataType.STRING, ${input$tagValue} != null ? ${input$tagValue} : "");
		_tile.update();
	}
}
