<html>
<body>
<p>Hello ${user.firstName}!</p> <br/>
${kcSanitize(msg("eventLoginErrorBodyHtml",timestamp,ipAddress))?no_esc}
System: ${event.clientName}
</body>
</html>
