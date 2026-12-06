<#include "mcitems.ftl">
(new Object() {
	public BlockFace getDirection(BlockData _d) {
		if (_d instanceof Directional _dir)
			return _dir.getFacing();
		if (_d instanceof Orientable _ori)
			return _ori.getAxis() == Axis.X ? BlockFace.EAST : (_ori.getAxis() == Axis.Z ? BlockFace.SOUTH : BlockFace.UP);
		return BlockFace.NORTH;
	}
}.getDirection(${mappedBlockToBlockData(input$block)}))
