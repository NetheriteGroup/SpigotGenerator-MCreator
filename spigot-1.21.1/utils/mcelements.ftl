<#function toResourceLocation string>
    <#if string?matches('"[^+]*"')>
        <#return "org.bukkit.NamespacedKey.fromString(" + string?lower_case + ")">
    <#else>
        <#return "org.bukkit.NamespacedKey.fromString((" + string + ").toLowerCase(java.util.Locale.ENGLISH))">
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
        <#return "(" + direction + " == BlockFace.EAST || " + direction + " == BlockFace.WEST ? org.bukkit.Axis.X : (" + direction + " == BlockFace.UP || " + direction + " == BlockFace.DOWN ? org.bukkit.Axis.Y : org.bukkit.Axis.Z))">
    </#if>
</#function>

<#function toArmorSlot slot>
    <#if slot == "/*@int*/0">
        <#return "org.bukkit.inventory.EquipmentSlot.FEET">
    <#elseif slot == "/*@int*/1">
        <#return "org.bukkit.inventory.EquipmentSlot.LEGS">
    <#elseif slot == "/*@int*/2">
        <#return "org.bukkit.inventory.EquipmentSlot.CHEST">
    <#elseif slot == "/*@int*/3">
        <#return "org.bukkit.inventory.EquipmentSlot.HEAD">
    <#else>
        <#return "org.bukkit.inventory.EquipmentSlot.HAND">
    </#if>
</#function>

<#function toBlockPos x y z world="world">
    <#return "new Location(" + world + ", " + opt.removeParentheses(x) + ", " + opt.removeParentheses(y) + ", " + opt.removeParentheses(z) + ")">
</#function>