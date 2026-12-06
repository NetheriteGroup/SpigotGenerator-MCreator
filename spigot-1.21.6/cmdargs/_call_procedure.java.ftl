<#include "procedures.java.ftl">
HashMap<String, String> cmdparams = new HashMap<>();
int[] index = { 0 };
Arrays.stream(args).forEach(param -> {
	cmdparams.put(Integer.toString(index[0]), param);
	index[0]++;
});

<@procedureToCode name=procedure dependencies=dependencies/>