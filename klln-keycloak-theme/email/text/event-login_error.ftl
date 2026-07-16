<#ftl output_format="plainText">
Hello ${user.firstName},
${msg("eventLoginErrorBody",timestamp,ipAddress)}
System: ${event.clientId?replace("-core", "")?upper_case}
