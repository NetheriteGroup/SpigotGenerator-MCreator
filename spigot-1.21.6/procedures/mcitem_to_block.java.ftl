<#include "mcitems.ftl">
/*@BlockState*/(${mappedMCItemToItemStackCode(input$source, 1)}.getType().isBlock() ? ${mappedMCItemToItemStackCode(input$source, 1)}.getType().createBlockData().createBlockState() : Material.AIR.createBlockData().createBlockState())
