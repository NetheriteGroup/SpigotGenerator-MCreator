main: ${package}.${JavaModName}
name: ${settings.getModName()?replace(" ", "")}
version: "${settings.getVersion()}"
authors: ["${settings.getAuthor()}"]
<#if settings.getDescription()?has_content>
description: "${settings.getDescription()?j_string}"
</#if>
<#if settings.getWebsiteURL()?has_content>
website: "${settings.getWebsiteURL()}"
</#if>
api-version: '1.21'
<#if w.hasElementsOfType("command")>

commands:
  <#list w.getElementsOfType("command") as command>
  ${command.getGeneratableElement().commandName}:
    permission: ${command.getGeneratableElement().commandName}.use
  </#list>
</#if>
