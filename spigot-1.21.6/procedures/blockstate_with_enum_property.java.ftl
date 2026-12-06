<#include "mcitems.ftl">
/*@BlockState*/(new Object() {
	public BlockState withProperty(BlockState _bs, String _prop, String _val) {
		if (_bs == null || _prop == null || _val == null)
			return _bs;
		String _dataStr = _bs.getBlockData().getAsString();
		if (_dataStr.contains(_prop + "=")) {
			String _updated = _dataStr.replaceFirst("(?<=[\\[,])" + java.util.regex.Pattern.quote(_prop) + "=[^,\\]]+", java.util.regex.Matcher.quoteReplacement(_prop + "=" + _val.toLowerCase(java.util.Locale.ENGLISH)));
			try {
				_bs.setBlockData(Bukkit.createBlockData(_updated));
			} catch (IllegalArgumentException ignored) {
			}
		}
		return _bs;
	}
}.withProperty(${mappedBlockToBlockStateCode(input$block)}, ${input$property}, ${input$value}))
