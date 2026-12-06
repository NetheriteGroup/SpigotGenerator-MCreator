(new Object() {
	public double nextDouble(double _min, double _max) {
		if (_min == _max)
			return _min;
		double _lo = Math.min(_min, _max);
		double _hi = Math.max(_min, _max);
		return java.util.concurrent.ThreadLocalRandom.current().nextDouble(_lo, _hi);
	}
}.nextDouble(${opt.removeParentheses(input$min)}, ${opt.removeParentheses(input$max)}))