{
	String _tag = ${input$tagName};
	if (${input$entity} != null && _tag != null) {
		NamespacedKey _key = new NamespacedKey(${JavaModName}.plugin, _tag.toLowerCase(java.util.Locale.ENGLISH).replaceAll("[^a-z0-9/._-]", "_"));
		${input$entity}.getPersistentDataContainer().set(_key, PersistentDataType.STRING, ${input$tagValue} != null ? ${input$tagValue} : "");
	}
}
