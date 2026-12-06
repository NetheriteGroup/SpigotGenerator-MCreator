<#include "mcitems.ftl">
{
	Block _block = world.getBlockAt(${opt.toInt(input$x)}, ${opt.toInt(input$y)}, ${opt.toInt(input$z)});
	BlockData _oldData = _block.getBlockData();
	<#if (field$nbt!"FALSE")?upper_case == "TRUE">
	ItemStack[] _savedContents = (_block.getState() instanceof org.bukkit.block.Container _oldContainer) ? _oldContainer.getInventory().getContents().clone() : null;
	</#if>
	BlockData _newData = ${mappedBlockToBlockData(input$block)};
	<#if (field$state!"FALSE")?upper_case == "TRUE">
	if (_oldData instanceof Directional _oldDir && _newData instanceof Directional _newDir && _newDir.getFaces().contains(_oldDir.getFacing())) {
		_newDir.setFacing(_oldDir.getFacing());
	}
	if (_oldData instanceof Orientable _oldOri && _newData instanceof Orientable _newOri && _newOri.getAxes().contains(_oldOri.getAxis())) {
		_newOri.setAxis(_oldOri.getAxis());
	}
	if (_oldData instanceof Waterlogged _oldWater && _newData instanceof Waterlogged _newWater) {
		_newWater.setWaterlogged(_oldWater.isWaterlogged());
	}
	if (_oldData instanceof Openable _oldOpen && _newData instanceof Openable _newOpen) {
		_newOpen.setOpen(_oldOpen.isOpen());
	}
	if (_oldData instanceof Powerable _oldPow && _newData instanceof Powerable _newPow) {
		_newPow.setPowered(_oldPow.isPowered());
	}
	if (_oldData instanceof Lightable _oldLit && _newData instanceof Lightable _newLit) {
		_newLit.setLit(_oldLit.isLit());
	}
	</#if>
	_block.setBlockData(_newData);
	<#if (field$nbt!"FALSE")?upper_case == "TRUE">
	if (_savedContents != null && _block.getState() instanceof org.bukkit.block.Container _newContainer) {
		Inventory _newInv = _newContainer.getInventory();
		int _limit = Math.min(_savedContents.length, _newInv.getSize());
		for (int _i = 0; _i < _limit; _i++) {
			_newInv.setItem(_i, _savedContents[_i]);
		}
	}
	</#if>
}
