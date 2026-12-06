<#include "mcitems.ftl">
/*@int*/(new Object() {
	public int getProperty(BlockData _data, String _prop) {
		if (_data == null || _prop == null)
			return -1;
		java.util.regex.Matcher _m = java.util.regex.Pattern.compile("(?<=[\\[,])" + java.util.regex.Pattern.quote(_prop) + "=([^,\\]]+)").matcher(_data.getAsString());
		if (_m.find()) {
			try {
				return Integer.parseInt(_m.group(1));
			} catch (NumberFormatException ignored) {
			}
		}
		return -1;
	}
}.getProperty(${mappedBlockToBlockData(input$block)}, ${input$property}))
