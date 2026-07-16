<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=false; section>
    <#if section = "header">
        ${kcSanitize(msg("errorTitle"))?no_esc}
    <#elseif section = "form">
        <div id="kc-error-message">
            <p class="instruction">${kcSanitize(message.summary)?no_esc}</p>
            <#if skipLink??>
            <#else>
                <#if client?? && client.baseUrl?has_content>
                    <p><a id="backToApplication" href="${client.baseUrl}">${kcSanitize(msg("backToApplication"))?no_esc}</a></p>
                </#if>
            </#if>

            <#-- Add the "Terminate Other Sessions" button -->
            <#assign sessionsActionUrl = "/auth/realms/${realm.name}/custom-session/terminate-other-sessions">

                <#if message.summary?contains("User is logged in on another device")>
                      <form id="terminate-sessions-form" method="POST" action="${sessionsActionUrl}">

                        <input type="hidden" name="action" value="terminate-sessions"/>
                        <input type="hidden" name="client_id" value="${client.clientId}"/>
                        <input type="hidden" name="username" value="${auth.attemptedUsername}"/>

                        <button type="submit" class="btn btn-info">
                             Terminate Other Sessions & Continue
                        </button>
                      </form>
                </#if>
        </div>

        <script>
          document.getElementById('terminate-sessions-form').addEventListener('submit', function (event) {
            event.preventDefault(); // prevent the default form submission

            const form = event.target;
            const formData = new URLSearchParams(new FormData(form)); // encodes as application/x-www-form-urlencoded

            fetch("${sessionsActionUrl}", {
              method: 'POST',
              headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
              },
              body: formData
            })
            .then(response => {
              if (response.ok) {
                // status 200-299
                location.reload();
              } else if (response.redirected) {
                // If backend responds with 302/303 redirect
                window.location.href = response.url;
              } else {
                console.error('Error terminating sessions', response.status);
              }
            })
            .catch(error => {
              console.error('Network error:', error);
            });
          });
        </script>
    </#if>
</@layout.registrationLayout>
