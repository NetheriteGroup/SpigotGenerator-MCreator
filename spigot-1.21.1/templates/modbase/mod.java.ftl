<#-- @formatter:off -->
/*
 *	MCreator note:
 *
 *	If you lock base mod element files, you can edit this file and the proxy files
 *	and they won't get overwritten. If you change your mod package or modid, you
 *	need to apply these changes to this file MANUALLY.
 *
 *
 *	If you do not lock base mod element files in Workspace settings, this file
 *	will be REGENERATED on each build.
 *
 */

package ${package};

import java.util.logging.Logger;
import org.bukkit.Server;
import org.bukkit.plugin.java.JavaPlugin;
<#if w.hasElementsOfType("command")>import ${package}.init.${JavaModName}Commands;</#if>
<#if w.hasElementsOfType("procedure")>import ${package}.init.${JavaModName}Procedures;</#if>

public class ${JavaModName} extends JavaPlugin {

	public static Logger LOGGER = Logger.getLogger("${JavaModName}");
	public static JavaPlugin plugin;
	public static Server server;

	@Override
	public void onEnable() {
		plugin = this;
		server = this.getServer();
		LOGGER = this.getLogger();

		<#if w.hasElementsOfType("command")>${JavaModName}Commands.register(this);</#if>
		<#if w.hasElementsOfType("procedure")>${JavaModName}Procedures.register(this);</#if>
	}

	@Override
	public void onDisable() {
	}
}
<#-- @formatter:on -->
