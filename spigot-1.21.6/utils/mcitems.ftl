<#function toMaterial mappedBlock>
    <#local clean = mappedBlock?replace("\"", "")?replace("'", "")?replace("minecraft:", "")?replace("Material.", "")?replace("Blocks.", "")?replace("Items.", "")?trim>
    <#if clean == "" || clean == "null">
        <#return "Material.AIR">
    </#if>
    <#return "java.util.Objects.requireNonNullElse(Material.matchMaterial(\"" + clean?lower_case + "\"), Material.AIR)">
</#function>

<#function mappedBlockToBlockData mappedBlock>
    <#if mappedBlock?starts_with("/*@BlockState*/")>
        <#return "(" + mappedBlock?replace("/*@BlockState*/", "") + ").getBlockData()">
    <#elseif mappedBlock?starts_with("/*@ItemStack*/")>
        <#return "(" + mappedBlock?replace("/*@ItemStack*/", "") + ").getType().createBlockData()">
    <#elseif mappedBlock?contains("/*@?*/")>
        <#assign outputs = mappedBlock?keep_after("/*@?*/")?keep_before_last(")")>
        <#return mappedBlock?keep_before("/*@?*/") + "?" + mappedBlockToBlockData(outputs?keep_before("/*@:*/"))
            + ":" + mappedBlockToBlockData(outputs?keep_after("/*@:*/")) + ")">
    <#else>
        <#return toMaterial(mappedBlock) + ".createBlockData()">
    </#if>
</#function>

<#function mappedBlockToBlockStateCode mappedBlock>
    <#if mappedBlock?starts_with("/*@BlockState*/")>
        <#return mappedBlock?replace("/*@BlockState*/", "")>
    <#elseif mappedBlock?starts_with("/*@ItemStack*/")>
        <#return "(" + mappedBlock?replace("/*@ItemStack*/", "") + ").getType().createBlockData().createBlockState()">
    <#elseif mappedBlock?contains("/*@?*/")>
        <#assign outputs = mappedBlock?keep_after("/*@?*/")?keep_before_last(")")>
        <#return mappedBlock?keep_before("/*@?*/") + "?" + mappedBlockToBlockStateCode(outputs?keep_before("/*@:*/"))
            + ":" + mappedBlockToBlockStateCode(outputs?keep_after("/*@:*/")) + ")">
    <#else>
        <#return toMaterial(mappedBlock) + ".createBlockData().createBlockState()">
    </#if>
</#function>

<#function mappedBlockToBlock mappedBlock>
    <#if mappedBlock?starts_with("/*@BlockState*/")>
        <#return "(" + mappedBlock?replace("/*@BlockState*/", "") + ").getType()">
    <#elseif mappedBlock?starts_with("/*@ItemStack*/")>
        <#return "(" + mappedBlock?replace("/*@ItemStack*/", "") + ").getType()">
    <#elseif mappedBlock?contains("/*@?*/")>
        <#assign outputs = mappedBlock?keep_after("/*@?*/")?keep_before_last(")")>
        <#return mappedBlock?keep_before("/*@?*/") + "?" + mappedBlockToBlock(outputs?keep_before("/*@:*/"))
            + ":" + mappedBlockToBlock(outputs?keep_after("/*@:*/")) + ")">
    <#else>
        <#return toMaterial(mappedBlock)>
    </#if>
</#function>

<#function mappedMCItemToItemStackCode mappedBlock amount=1>
    <#if mappedBlock?starts_with("/*@ItemStack*/")>
        <#return mappedBlock?replace("/*@ItemStack*/", "")>
    <#elseif mappedBlock?starts_with("/*@BlockState*/")>
        <#return toItemStack("(" + mappedBlock?replace("/*@BlockState*/", "") + ").getType()", amount)>
    <#elseif mappedBlock?contains("/*@?*/")>
        <#assign outputs = mappedBlock?keep_after("/*@?*/")?keep_before_last(")")>
        <#return mappedBlock?keep_before("/*@?*/") + "?" + mappedMCItemToItemStackCode(outputs?keep_before("/*@:*/"), amount)
            + ":" + mappedMCItemToItemStackCode(outputs?keep_after("/*@:*/"), amount) + ")">
    <#else>
        <#return toItemStack(toMaterial(mappedBlock), amount)>
    </#if>
</#function>

<#function toItemStack item amount=1>
    <#if amount?is_number && amount == 1>
        <#return "new ItemStack(" + item + ")">
    <#elseif amount?is_number>
        <#return "new ItemStack(" + item + ", " + amount?floor + ")">
    <#else>
        <#return "new ItemStack(" + item + ", (int) (" + amount + "))">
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