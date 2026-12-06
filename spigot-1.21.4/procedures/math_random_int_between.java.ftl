/*@int*/(new Object() {
	public int nextInt(int _min, int _max) {
		if (_min == _max)
			return _min;
		int _lo = Math.min(_min, _max);
		int _hi = Math.max(_min, _max);
		return java.util.concurrent.ThreadLocalRandom.current().nextInt(_lo, _hi + 1);
	}
}.nextInt(${opt.toInt(input$min)}, ${opt.toInt(input$max)}))