<#assign fluidMode = (field$fluid_mode!"NONE")?replace("NONE", "NEVER")?replace("ANY", "ALWAYS")>/*@int*/(new Object() {
	public int getLookY(Entity _ent) {
		if (_ent instanceof LivingEntity _livEnt) {
			RayTraceResult _res = _livEnt.rayTraceBlocks(${input$maxdistance}, FluidCollisionMode.${fluidMode});
			if (_res != null && _res.getHitBlock() != null)
				return _res.getHitBlock().getY();
		}
		return _ent != null ? _ent.getLocation().getBlockY() : 0;
	}
}.getLookY(${input$entity}))