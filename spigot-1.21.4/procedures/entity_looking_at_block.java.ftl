<#assign fluidMode = (field$fluid_mode!"NONE")?replace("NONE", "NEVER")?replace("ANY", "ALWAYS")>(new Object() {
	public boolean isLookingAtBlock(Entity _ent) {
		if (_ent instanceof LivingEntity _livEnt) {
			RayTraceResult _res = _livEnt.rayTraceBlocks(${input$maxdistance}, FluidCollisionMode.${fluidMode});
			return _res != null && _res.getHitBlock() != null;
		}
		return false;
	}
}.isLookingAtBlock(${input$entity}))