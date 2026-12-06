<#assign fluidMode = (field$fluid_mode!"NONE")?replace("NONE", "NEVER")?replace("ANY", "ALWAYS")>/*@int*/(new Object() {
	public int getLookX(Entity _ent) {
		if (_ent instanceof LivingEntity _livEnt) {
			RayTraceResult _res = _livEnt.rayTraceBlocks(${input$maxdistance}, FluidCollisionMode.${fluidMode});
			if (_res != null && _res.getHitBlock() != null)
				return _res.getHitBlock().getX();
		}
		return _ent != null ? _ent.getLocation().getBlockX() : 0;
	}
}.getLookX(${input$entity}))