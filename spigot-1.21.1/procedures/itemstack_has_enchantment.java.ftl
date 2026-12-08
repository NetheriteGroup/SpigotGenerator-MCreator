<#include "mcitems.ftl">
(${mappedMCItemToItemStackCode(input$item, 1)}.getEnchantmentLevel(${generator.map(field$enhancement, "enchantments")}) != 0)