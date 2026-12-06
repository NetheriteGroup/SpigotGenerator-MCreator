<#include "mcelements.ftl">
<#include "mcitems.ftl">
world.spawnFallingBlock(${toBlockPos(input$x, input$y, input$z)}, ${mappedBlockToBlockStateCode(input$block)});