<#function stripNamespace value>
    <#local cleaned = value?replace("\"", "")?trim>
    <#if cleaned?contains(":")>
        <#local cleaned = cleaned?keep_after_last(":")>
    </#if>
    <#if cleaned?contains(".")>
        <#local cleaned = cleaned?keep_after_last(".")>
    </#if>
    <#if cleaned?contains("#")>
        <#local cleaned = cleaned?keep_before("#")>
    </#if>
    <#local upper = cleaned?upper_case>
    <#if upper == "FLOWING_WATER"><#return "WATER">
    <#elseif upper == "FLOWING_LAVA"><#return "LAVA">
    <#elseif upper == "GRASS" || upper == "TALLGRASS"><#return "SHORT_GRASS">
    <#elseif upper == "DOUBLE_PLANT"><#return "TALL_GRASS">
    <#elseif upper == "WEB"><#return "COBWEB">
    <#elseif upper == "NOTEBLOCK"><#return "NOTE_BLOCK">
    <#elseif upper == "MOB_SPAWNER"><#return "SPAWNER">
    <#elseif upper == "HARDENED_CLAY"><#return "TERRACOTTA">
    <#elseif upper == "STAINED_HARDENED_CLAY"><#return "WHITE_TERRACOTTA">
    <#elseif upper == "STAINED_GLASS"><#return "WHITE_STAINED_GLASS">
    <#elseif upper == "WOOL"><#return "WHITE_WOOL">
    <#elseif upper == "CARPET"><#return "WHITE_CARPET">
    <#elseif upper == "CONCRETE"><#return "WHITE_CONCRETE">
    <#elseif upper == "BANNER"><#return "WHITE_BANNER">
    <#elseif upper == "BED"><#return "RED_BED">
    <#elseif upper == "PLANKS"><#return "OAK_PLANKS">
    <#elseif upper == "LOG"><#return "OAK_LOG">
    <#elseif upper == "LEAVES"><#return "OAK_LEAVES">
    <#elseif upper == "SAPLING"><#return "OAK_SAPLING">
    <#elseif upper == "BRICK_BLOCK"><#return "BRICKS">
    <#elseif upper == "STONEBRICK"><#return "STONE_BRICKS">
    <#elseif upper == "NETHER_BRICK"><#return "NETHER_BRICKS">
    <#elseif upper == "SLIME"><#return "SLIME_BLOCK">
    <#elseif upper == "MAGMA"><#return "MAGMA_BLOCK">
    <#elseif upper == "MELON_BLOCK"><#return "MELON">
    <#elseif upper == "SNOW_LAYER"><#return "SNOW">
    <#elseif upper == "REEDS"><#return "SUGAR_CANE">
    <#elseif upper == "GOLDEN_RAIL"><#return "POWERED_RAIL">
    <#elseif upper == "WOODEN_DOOR"><#return "OAK_DOOR">
    <#elseif upper == "TRAPDOOR"><#return "OAK_TRAPDOOR">
    <#elseif upper == "FENCE"><#return "OAK_FENCE">
    <#elseif upper == "FENCE_GATE"><#return "OAK_FENCE_GATE">
    <#elseif upper == "WOODEN_BUTTON"><#return "OAK_BUTTON">
    <#elseif upper == "WOODEN_PRESSURE_PLATE"><#return "OAK_PRESSURE_PLATE">
    <#elseif upper == "STANDING_SIGN" || upper == "SIGN"><#return "OAK_SIGN">
    <#elseif upper == "WALL_SIGN"><#return "OAK_WALL_SIGN">
    <#elseif upper == "BOAT"><#return "OAK_BOAT">
    <#elseif upper == "DYE"><#return "INK_SAC">
    <#elseif upper == "FISH"><#return "COD">
    <#elseif upper == "COOKED_FISH"><#return "COOKED_COD">
    <#elseif upper == "SKULL"><#return "SKELETON_SKULL">
    <#elseif upper == "QUARTZ_ORE"><#return "NETHER_QUARTZ_ORE">
    <#elseif upper == "SPECKLED_MELON"><#return "GLISTERING_MELON_SLICE">
    <#elseif upper == "VOID_AIR" || upper == "CAVE_AIR"><#return "AIR">
    <#else><#return upper>
    </#if>
</#function>

<#function mappedBlockToMaterial mappedBlock>
    <#if mappedBlock?starts_with("/*@BlockState*/")>
        <#return mappedBlock?replace("/*@BlockState*/", "") + ".getType()">
    <#elseif mappedBlock?contains("/*@?*/")>
        <#assign outputs = mappedBlock?keep_after("/*@?*/")?keep_before_last(")")>
        <#return mappedBlock?keep_before("/*@?*/") + "?" + mappedBlockToMaterial(outputs?keep_before("/*@:*/"))
            + ":" + mappedBlockToMaterial(outputs?keep_after("/*@:*/")) + ")">
    <#else>
        <#return "Material." + stripNamespace(mappedBlock)>
    </#if>
</#function>

<#function mappedBlockToBlockData mappedBlock>
    <#if mappedBlock?starts_with("/*@BlockState*/")>
        <#return mappedBlock?replace("/*@BlockState*/", "") + ".getBlockData()">
    <#elseif mappedBlock?contains("/*@?*/")>
        <#assign outputs = mappedBlock?keep_after("/*@?*/")?keep_before_last(")")>
        <#return mappedBlock?keep_before("/*@?*/") + "?" + mappedBlockToBlockData(outputs?keep_before("/*@:*/"))
            + ":" + mappedBlockToBlockData(outputs?keep_after("/*@:*/")) + ")">
    <#else>
        <#return "Bukkit.createBlockData(Material." + stripNamespace(mappedBlock) + ")">
    </#if>
</#function>

<#function mappedBlockToBlockStateCode mappedBlock>
    <#if mappedBlock?starts_with("/*@BlockState*/")>
        <#return mappedBlock?replace("/*@BlockState*/", "")>
    <#elseif mappedBlock?contains("/*@?*/")>
        <#assign outputs = mappedBlock?keep_after("/*@?*/")?keep_before_last(")")>
        <#return mappedBlock?keep_before("/*@?*/") + "?" + mappedBlockToBlockStateCode(outputs?keep_before("/*@:*/"))
            + ":" + mappedBlockToBlockStateCode(outputs?keep_after("/*@:*/")) + ")">
    <#else>
        <#return "Bukkit.createBlockData(Material." + stripNamespace(mappedBlock) + ").createBlockState()">
    </#if>
</#function>

<#function mappedBlockToBlock mappedBlock>
    <#if mappedBlock?starts_with("/*@BlockState*/")>
        <#return mappedBlock?replace("/*@BlockState*/", "") + ".getType()">
    <#elseif mappedBlock?contains("/*@?*/")>
        <#assign outputs = mappedBlock?keep_after("/*@?*/")?keep_before_last(")")>
        <#return mappedBlock?keep_before("/*@?*/") + "?" + mappedBlockToBlock(outputs?keep_before("/*@:*/"))
            + ":" + mappedBlockToBlock(outputs?keep_after("/*@:*/")) + ")">
    <#else>
        <#return "Material." + stripNamespace(mappedBlock)>
    </#if>
</#function>

<#function mappedMCItemToItemStackCode mappedBlock amount=1>
    <#if mappedBlock?starts_with("/*@ItemStack*/")>
        <#return mappedBlock?replace("/*@ItemStack*/", "")>
    <#elseif mappedBlock?contains("/*@?*/")>
        <#assign outputs = mappedBlock?keep_after("/*@?*/")?keep_before_last(")")>
        <#return mappedBlock?keep_before("/*@?*/") + "?" + mappedMCItemToItemStackCode(outputs?keep_before("/*@:*/"), amount)
            + ":" + mappedMCItemToItemStackCode(outputs?keep_after("/*@:*/"), amount) + ")">
    <#else>
        <#return toItemStack("Material." + stripNamespace(mappedBlock), amount)>
    </#if>
</#function>

<#function toItemStack item amount>
    <#if amount?is_number>
        <#if amount == 1>
            <#return "new ItemStack(" + item + ")">
        <#else>
            <#return "new ItemStack(" + item + ", " + amount?floor + ")">
        </#if>
    <#elseif amount == "1" || amount == "/*@int*/1">
        <#return "new ItemStack(" + item + ")">
    <#else>
        <#return "new ItemStack(" + item + ", (int)(" + amount + "))">
    </#if>
</#function>

<#function mappedElementToRegistryEntry mappedElement>
    <#return JavaModName + generator.isBlock(mappedElement)?then("Blocks", "Items") + "."
    + generator.getRegistryNameFromFullName(mappedElement)?upper_case + transformExtension(mappedElement)?upper_case>
</#function>

<#function transformExtension mappedBlock>
    <#assign extension = mappedBlock?keep_after_last(".")?replace("body", "chestplate")?replace("legs", "leggings")>
    <#return (extension?has_content)?then("_" + extension, "")>
</#function>