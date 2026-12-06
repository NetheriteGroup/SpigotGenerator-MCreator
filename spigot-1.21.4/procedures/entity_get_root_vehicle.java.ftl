(new Object() {
	public Entity getRootVehicle(Entity _ent) {
		if (_ent == null)
			return null;
		Entity _vehicle = _ent.getVehicle();
		while (_vehicle != null && _vehicle.getVehicle() != null) {
			_vehicle = _vehicle.getVehicle();
		}
		return _vehicle;
	}
}.getRootVehicle(${input$entity}))