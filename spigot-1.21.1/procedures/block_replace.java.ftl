<#include "mcitems.ftl">
world.getBlockAt((int) Math.floor(${input$x}), (int) Math.floor(${input$y}), (int) Math.floor(${input$z})).setBlockData(${mappedBlockToBlockData(input$block)});
