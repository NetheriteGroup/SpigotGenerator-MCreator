<#--
 # This file is part of Spigot-Generator-MCreator.
 # Copyright (C) 2020-2023, Netherite Group, opensource contributors
 #
 # Spigot-Generator-MCreator is free software: you can redistribute it and/or modify
 # it under the terms of the GNU Lesser General Public License as published by
 # the Free Software Foundation, either version 3 of the License, or
 # (at your option) any later version.
 # Spigot-Generator-MCreator is distributed in the hope that it will be useful,
 # but WITHOUT ANY WARRANTY; without even the implied warranty of
 # MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 # GNU Lesser General Public License for more details.
 #
 # You should have received a copy of the GNU Lesser General Public License
 # along with Spigot-Generator-MCreator.  If not, see <https://www.gnu.org/licenses/>.
-->
<#-- @formatter:off -->
<#include "procedures.java.ftl">

package ${package}.commands;

import java.util.Arrays;
import java.util.HashMap;
<#if w.hasElementsOfType("procedure")>import ${package}.procedures.*;</#if>
import org.bukkit.World;
import org.bukkit.entity.Entity;
import org.bukkit.command.Command;
import org.bukkit.command.CommandExecutor;
import org.bukkit.command.CommandSender;
import org.bukkit.command.BlockCommandSender;

public class ${name} implements CommandExecutor {

	@Override
	public boolean onCommand(CommandSender sender, Command cmd, String label, String[] args) {
		if (cmd.getName().equalsIgnoreCase("${data.commandName}") && sender.hasPermission("${data.commandName}.use")) {
			double x = 0;
			double y = 0;
			double z = 0;

			Entity entity = null;

			World world = sender.getServer().getWorlds().isEmpty() ? null : sender.getServer().getWorlds().get(0);

			if (sender instanceof Entity _entity) {
				entity = _entity;

				x = entity.getLocation().getX();
				y = entity.getLocation().getY();
				z = entity.getLocation().getZ();

				world = entity.getWorld();

			} else if (sender instanceof BlockCommandSender _blockSender) {
				x = _blockSender.getBlock().getLocation().getX();
				y = _blockSender.getBlock().getLocation().getY();
				z = _blockSender.getBlock().getLocation().getZ();

				world = _blockSender.getBlock().getWorld();
			}

			${argscode}

			return true;
		}
		return false;
	}
}
<#-- @formatter:on -->