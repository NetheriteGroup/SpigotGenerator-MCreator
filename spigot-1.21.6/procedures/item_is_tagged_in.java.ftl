<#include "mcitems.ftl">
(new Object() {
	public boolean isTagged(Material _mat, String _tagName) {
		if (_mat == null || _tagName == null)
			return false;
		String _clean = _tagName.startsWith("#") ? _tagName.substring(1) : _tagName;
		NamespacedKey _key = NamespacedKey.fromString(_clean.toLowerCase(java.util.Locale.ENGLISH));
		if (_key == null)
			return false;
		Tag<Material> _tag = Bukkit.getTag(Tag.REGISTRY_ITEMS, _key, Material.class);
		return _tag != null && _tag.isTagged(_mat);
	}
}.isTagged(${mappedMCItemToItemStackCode(input$a, 1)}.getType(), ${input$b}))
