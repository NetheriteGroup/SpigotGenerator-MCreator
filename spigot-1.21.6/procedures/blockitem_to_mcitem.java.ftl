<#include "mcitems.ftl">
/*@ItemStack*/(new ItemStack(${mappedBlockToBlock(input$source)}.isItem() ? ${mappedBlockToBlock(input$source)} : Material.AIR))
