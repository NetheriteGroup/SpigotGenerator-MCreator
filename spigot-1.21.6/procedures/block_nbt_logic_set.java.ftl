{
	Block _block = world.getBlockAt(${opt.toInt(input$x)}, ${opt.toInt(input$y)}, ${opt.toInt(input$z)});
	String _tag = ${input$tagName};
	if (_tag != null && _block.getState() instanceof TileState _tile) {
		NamespacedKey _key = new NamespacedKey(${JavaModName}.plugin, _tag.toLowerCase(java.util.Locale.ENGLISH).replaceAll("[^a-z0-9/._-]", "_"));
		_tile.getPersistentDataContainer().set(_key, PersistentDataType.BYTE, (${input$tagValue}) ? (byte) 1 : (byte) 0);
		_tile.update();
	}
}
