<#include "mcitems.ftl">
<#include "mcelements.ftl">
world.spawnFallingBlock(${toBlockPos(input$x, input$y, input$z)}, ${mappedBlockToBlockData(input$block)});