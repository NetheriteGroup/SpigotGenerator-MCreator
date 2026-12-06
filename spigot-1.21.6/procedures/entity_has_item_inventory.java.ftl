<#include "mcitems.ftl">
(${input$entity} instanceof Player _playerHasItem && _playerHasItem.getInventory().containsAtLeast(${mappedMCItemToItemStackCode(input$item, 1)}, 1))