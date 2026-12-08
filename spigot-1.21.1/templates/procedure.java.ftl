<#--
 # This file is part of Spigot-Generator-MCreator.
 # Copyright (C) 2020-2023, Goldorion, opensource contributors
 #
 # Spigot-Generator-MCreator is free software: you can redistribute it and/or modify
 # it under the terms of the GNU Lesser General Public License as published by
 # the Free Software Foundation, either version 3 of the License, or
 # (at your option) any later version.
 #
 # Spigot-Generator-MCreator is distributed in the hope that it will be useful,
 # but WITHOUT ANY WARRANTY; without even the implied warranty of
 # MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 # GNU Lesser General Public License for more details.
 #
 # You should have received a copy of the GNU Lesser General Public License
 # along with Spigot-Generator-MCreator.  If not, see <https://www.gnu.org/licenses/>.
-->
<#-- @formatter:off -->
package ${package}.procedures;

import ${package}.${JavaModName};
import org.bukkit.Bukkit;
import org.bukkit.Location;
import org.bukkit.Material;
import org.bukkit.World;
import org.bukkit.block.Block;
import org.bukkit.block.BlockFace;
import org.bukkit.block.BlockState;
import org.bukkit.entity.Entity;
import org.bukkit.entity.LivingEntity;
import org.bukkit.entity.Player;
import org.bukkit.event.Cancellable;
import org.bukkit.event.Event;
import org.bukkit.event.EventHandler;
import org.bukkit.event.Listener;
<#if trigger_code?has_content>
import org.bukkit.event.block.*;
import org.bukkit.event.entity.*;
import org.bukkit.event.inventory.*;
import org.bukkit.event.player.*;
import org.bukkit.event.server.*;
import org.bukkit.event.world.*;
</#if>
import org.bukkit.inventory.ItemStack;

<#assign nullableDependencies = []/>
<#if !(data.skipDependencyNullCheck!false)>
<#list dependencies![] as dependency>
	<#if dependency.getRawType() != "number"
		&& dependency.getRawType() != "logic"
		&& dependency.getRawType() != "world"
		&& dependency.getRawType() != "itemstack"
		&& dependency.getRawType() != "blockstate"
		&& dependency.getRawType() != "actionresulttype"
		&& dependency.getRawType() != "cmdcontext">
		<#assign nullableDependencies += [dependency.getName()]/>
	</#if>
</#list>
</#if>

<#assign returnTypeJava = "void"/>
<#assign returnTypeDefault = ""/>
<#if return_type??>
	<#assign returnTypeJava = return_type.getJavaType(generator.getWorkspace())/>
	<#assign returnTypeDefault = return_type.getDefaultValue(generator.getWorkspace())/>
</#if>

<#if trigger_code?has_content>
${trigger_code}
<#else>
public class ${name}Procedure implements Listener {
</#if>

	<#if trigger_code?has_content>
	public static ${returnTypeJava} execute(
		<#list dependencies![] as dependency>
			${dependency.getType(generator.getWorkspace())} ${dependency.getName()}<#if dependency?has_next>, </#if>
		</#list>
	) {
		<#if return_type??>return </#if>execute(null<#if (dependencies![])?has_content>, </#if><#list dependencies![] as dependency>${dependency.getName()}<#if dependency?has_next>, </#if></#list>);
	}
	</#if>

	<#if trigger_code?has_content>private <#else>public </#if>static ${returnTypeJava} execute(
		<#if trigger_code?has_content>Event event<#if (dependencies![])?has_content>, </#if></#if>
		<#list dependencies![] as dependency>
			${dependency.getType(generator.getWorkspace())} ${dependency.getName()}<#if dependency?has_next>, </#if>
		</#list>
	) {
		<#if nullableDependencies?has_content>
		if (<#list nullableDependencies as dependency>${dependency} == null<#if dependency?has_next> || </#if></#list>)
			return<#if return_type??> ${returnTypeDefault}</#if>;
		</#if>

		<#list localvariables![] as var>
		${var.getType().getJavaType(generator.getWorkspace())} ${var.getName()} = ${var.getType().getDefaultValue(generator.getWorkspace())};
		</#list>

		${procedurecode!""}
	}

	${extra_templates_code!""}
}
<#-- @formatter:on -->
