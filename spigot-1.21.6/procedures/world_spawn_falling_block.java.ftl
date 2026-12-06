<#include "mcelements.ftl">
<#include "mcitems.ftl">
world.spawnFallingBlock(${toBlockPos(input$x, input$y, input$z)}, ${mappedBlockToBlockData(input$block)});