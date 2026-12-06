<#function toResourceLocation string>
    <#if string?matches('"[^+]*"')>
        <#return "NamespacedKey.fromString(" + string?lower_case + ")">
    <#else>
        <#return "NamespacedKey.fromString((" + string + ").toLowerCase(java.util.Locale.ENGLISH))">
    </#if>
</#function>

<#function toAxis direction>
    <#if (direction == "BlockFace.EAST") || (direction == "BlockFace.WEST")>
        <#return "org.bukkit.Axis.X">
    <#elseif (direction == "BlockFace.UP") || (direction == "BlockFace.DOWN")>
        <#return "org.bukkit.Axis.Y">
    <#elseif (direction == "BlockFace.NORTH") || (direction == "BlockFace.SOUTH")>
        <#return "org.bukkit.Axis.Z">
    <#else>
        <#return "org.bukkit.Axis.Y">
    </#if>
</#function>

<#function toArmorSlot slot>
    <#if slot == "/*@int*/0" || slot == "0">
        <#return "EquipmentSlot.FEET">
    <#elseif slot == "/*@int*/1" || slot == "1">
        <#return "EquipmentSlot.LEGS">
    <#elseif slot == "/*@int*/2" || slot == "2">
        <#return "EquipmentSlot.CHEST">
    <#elseif slot == "/*@int*/3" || slot == "3">
        <#return "EquipmentSlot.HEAD">
    <#else>
        <#return "EquipmentSlot.HAND">
    </#if>
</#function>

<#function toBlockPos x y z world="world">
    <#return "new Location(" + world + ", " + opt.removeParentheses(x) + ", " + opt.removeParentheses(y) + ", " + opt.removeParentheses(z) + ")">
</#function>