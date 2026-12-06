<#include "procedures.java.ftl">
HashMap<String, String> cmdparams = new HashMap<>();
for (int index = 0; index < args.length; index++) {
	cmdparams.put(Integer.toString(index), args[index]);
}

<@procedureToCode name=procedure dependencies=dependencies/>