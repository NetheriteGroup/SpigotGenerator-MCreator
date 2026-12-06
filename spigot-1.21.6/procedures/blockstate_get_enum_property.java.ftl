<#include "mcitems.ftl">
(new Object() {
	public String getProperty(BlockData _data, String _prop) {
		if (_data == null || _prop == null)
			return "";
		java.util.regex.Matcher _m = java.util.regex.Pattern.compile("(?<=[\\[,])" + java.util.regex.Pattern.quote(_prop) + "=([^,\\]]+)").matcher(_data.getAsString());
		return _m.find() ? _m.group(1) : "";
	}
}.getProperty(${mappedBlockToBlockData(input$block)}, ${input$property}))
