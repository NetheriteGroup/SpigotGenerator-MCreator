main: ${package}.${JavaModName}
name: ${settings.getModName()?replace("[^A-Za-z0-9_.-]", "", "r")}
version: '${settings.getVersion()?replace("'", "''")}'
authors: ['${settings.getAuthor()?replace("'", "''")}']
<#if settings.getDescription()?has_content>
description: '${settings.getDescription()?replace("'", "''")}'
</#if>
<#if settings.getWebsiteURL()?has_content>
website: '${settings.getWebsiteURL()?replace("'", "''")}'
</#if>
api-version: '1.21'
<#if w.hasElementsOfType("command")>

commands:
  <#list w.getElementsOfType("command") as command>
  ${command.getGeneratableElement().commandName}:
    permission: ${command.getGeneratableElement().commandName}.use
  </#list>
</#if>