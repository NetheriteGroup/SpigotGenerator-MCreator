<#include "mcitems.ftl">
world.playEffect(new Location(world, ${input$x}, ${input$y}, ${input$z}), Effect.STEP_SOUND, ${mappedBlockToBlock(input$block)});
