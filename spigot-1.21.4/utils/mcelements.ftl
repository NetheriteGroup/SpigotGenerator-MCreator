<#function toResourceLocation string>
    <#if string?matches('"[^+]*"')>
        <#return "NamespacedKey.fromString(" + string?lower_case + ")">
    <#else>
        <#return "NamespacedKey.fromString((" + string + ").toLowerCase(java.util.Locale.ENGLISH))">
    </#if>
</#function>

<#function toAxis direction>
    <#if (direction == "BlockFace.EAST") || (direction == "BlockFace.WEST")>
        <#return "Axis.X">
    <#elseif (direction == "BlockFace.UP") || (direction == "BlockFace.DOWN")>
        <#return "Axis.Y">
    <#elseif (direction == "BlockFace.NORTH") || (direction == "BlockFace.SOUTH")>
        <#return "Axis.Z">
    <#else>
        <#return "((" + direction + " == BlockFace.EAST || " + direction + " == BlockFace.WEST) ? Axis.X : ((" + direction + " == BlockFace.UP || " + direction + " == BlockFace.DOWN) ? Axis.Y : Axis.Z))">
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
        <#return "(((int) (" + slot + ")) == 0 ? EquipmentSlot.FEET : (((int) (" + slot + ")) == 1 ? EquipmentSlot.LEGS : (((int) (" + slot + ")) == 2 ? EquipmentSlot.CHEST : EquipmentSlot.HEAD)))">
    </#if>
</#function>

<#function toBlockPos x y z world="world">
    <#return "new Location(" + world + ", " + opt.removeParentheses(x) + ", " + opt.removeParentheses(y) + ", " + opt.removeParentheses(z) + ")">
</#function>