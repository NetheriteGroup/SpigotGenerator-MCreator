{
	if (${input$entity} instanceof Player _player) {
		for (ItemStack _item : _player.getInventory().getContents()) {
			ItemStack itemstackiterator = _item != null ? _item : new ItemStack(Material.AIR);
			${statement$foreach}
		}
	}
}