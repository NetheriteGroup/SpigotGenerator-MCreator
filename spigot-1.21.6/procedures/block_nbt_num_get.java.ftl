(new Object() {
	public double getValue(Block _block, String _tag) {
		if (_tag != null && _block.getState() instanceof TileState _tile) {
			NamespacedKey _key = new NamespacedKey(${JavaModName}.plugin, _tag.toLowerCase(java.util.Locale.ENGLISH).replaceAll("[^a-z0-9/._-]", "_"));
			return _tile.getPersistentDataContainer().getOrDefault(_key, PersistentDataType.DOUBLE, 0.0);
		}
		return 0;
	}
}.getValue(world.getBlockAt(${opt.toInt(input$x)}, ${opt.toInt(input$y)}, ${opt.toInt(input$z)}), ${input$tagName}))
