<#include "mcitems.ftl">
world.getBlockAt(${opt.toInt(input$x)}, ${opt.toInt(input$y)}, ${opt.toInt(input$z)}).setBlockData(${mappedBlockToBlockData(input$block)});
