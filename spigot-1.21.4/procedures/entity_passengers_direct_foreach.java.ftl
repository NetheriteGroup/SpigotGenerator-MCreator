if (${input$entity} != null) {
	for (Entity entityiterator : new ArrayList<>(${input$entity}.getPassengers())) {
		${statement$foreach}
	}
}