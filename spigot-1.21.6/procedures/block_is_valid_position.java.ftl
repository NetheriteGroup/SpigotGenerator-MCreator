<#include "mcitems.ftl">
(world.getBlockAt(${opt.toInt(input$x)}, ${opt.toInt(input$y)}, ${opt.toInt(input$z)}).canPlace(${mappedBlockToBlockData(input$block)}))
