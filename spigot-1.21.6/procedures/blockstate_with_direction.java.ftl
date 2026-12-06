<#include "mcitems.ftl">
/*@BlockState*/(new Object() {
	public BlockState withDirection(BlockState _bs, BlockFace _dir) {
		BlockData _d = _bs.getBlockData();
		if (_d instanceof Directional _directional && _directional.getFaces().contains(_dir)) {
			_directional.setFacing(_dir);
			_bs.setBlockData(_directional);
		} else if (_d instanceof Orientable _orientable) {
			Axis _axis = (_dir == BlockFace.EAST || _dir == BlockFace.WEST) ? Axis.X : ((_dir == BlockFace.NORTH || _dir == BlockFace.SOUTH) ? Axis.Z : Axis.Y);
			if (_orientable.getAxes().contains(_axis)) {
				_orientable.setAxis(_axis);
				_bs.setBlockData(_orientable);
			}
		}
		return _bs;
	}
}.withDirection(${mappedBlockToBlockStateCode(input$block)}, ${input$direction}))
