<#include "mcitems.ftl">
${mappedMCItemToItemStackCode(input$item, 1)}.addUnsafeEnchantment(${generator.map(field$enhancement, "enchantments")}, ${opt.toInt(input$level)});