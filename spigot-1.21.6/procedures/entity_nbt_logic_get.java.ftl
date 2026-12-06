(new Object() {
	public boolean getValue(Entity _ent, String _tag) {
		if (_ent != null && _tag != null) {
			NamespacedKey _key = new NamespacedKey(${JavaModName}.plugin, _tag.toLowerCase(java.util.Locale.ENGLISH).replaceAll("[^a-z0-9/._-]", "_"));
			return _ent.getPersistentDataContainer().getOrDefault(_key, PersistentDataType.BYTE, (byte) 0) != 0;
		}
		return false;
	}
}.getValue(${input$entity}, ${input$tagName}))
