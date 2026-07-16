<#import "template.ftl" as layout>
<@layout.registrationLayout displayInfo=true displayMessage=!messagesPerField.existsError('username'); section>
    <#if section = "header">
      <#--  <div class="text-center my-3">
        <h1 class="title">${msg("emailForgotTitle")}</h1>
        <p class="f-14 form-label">Enter
          your <#if !realm.loginWithEmailAllowed>${msg("username")}<#elseif !realm.registrationEmailAsUsername>${msg("usernameOrEmail")}<#else>${msg("email")}</#if></p>
      </div>  -->

    <#elseif section = "info" >
      <div class="text-center mb-1 fw-bold" style="color: var(--header-text-color);">${msg("emailForgotTitle")}</div>

      <div class="border-bottom pb-3 mb-3 text-center" style="font-size: 15px;">
        <#if realm.duplicateEmailsAllowed>
            ${msg("emailInstructionUsername")}
        <#else>
            ${msg("emailInstruction")}
        </#if>
      </div>

    <#elseif section = "form">
      <form id="kc-reset-password-form" class="${properties.kcFormClass!}" action="${url.loginAction}" method="post">
        <div class="${properties.kcFormGroupClass!}">
          <div class="${properties.kcLabelWrapperClass!}">
            <label for="username"
                   class="${properties.kcLabelClass!}"><#if !realm.loginWithEmailAllowed>${msg("username")}<#elseif !realm.registrationEmailAsUsername>${msg("email")}<#else>${msg("email")}</#if></label>
          </div>
          <div class="${properties.kcInputWrapperClass!}">
            <input type="email" id="username" name="username" class="${properties.kcInputClass!}" autofocus autocomplete="off" required
                   aria-invalid="<#if messagesPerField.existsError('username')>true</#if>"/>
              <#if messagesPerField.existsError('username')>
                <span id="input-error-username" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                                    ${kcSanitize(messagesPerField.get('username'))?no_esc}
                        </span>
              </#if>
          </div>
        </div>
        <div class="${properties.kcFormGroupClass!} ${properties.kcFormSettingClass!}">
          <div id="kc-form-buttons" class="${properties.kcFormButtonsClass!} mt-2">
              <input id="submitButton"
                     disabled
                     class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!}"
                     type="submit" value="${msg("doSubmit")}"/>
          </div>

          <div id="kc-form-options" class="${properties.kcFormOptionsClass!} mt-3 text-center" style="font-size: 14px;">
            <div class="${properties.kcFormOptionsWrapperClass!}">
              <span><a href="${url.loginUrl}">${kcSanitize(msg("backToLogin"))?no_esc}</a></span>
            </div>
          </div>
        </div>
      </form>

        <script>
            document.addEventListener("DOMContentLoaded", function () {
                const emailInput = document.getElementById("username");
                const submitButton = document.getElementById("submitButton");

                const emailRegex = /^(?![^\s@]+@[a-zA-Z0-9-]+(?:\.[a-zA-Z0-9-]+)*\.com\.com$)[^\s@]+@[a-zA-Z0-9-]+(?:\.[a-zA-Z0-9-]+)*\.[a-zA-Z]{2,}$/;

                function updateButtonState() {
                    const email = emailInput.value.trim();
                    submitButton.disabled = !email || !emailRegex.test(email);
                }

                emailInput.addEventListener("input", updateButtonState);

                // Poll to catch browser autofill, which fires after DOMContentLoaded
                let checks = 0;
                const autofillPoller = setInterval(function () {
                    updateButtonState();
                    checks++;
                    if (checks >= 20) clearInterval(autofillPoller);
                }, 100);
            });
        </script>
        <script>
            document.addEventListener("DOMContentLoaded", function () {
                const usernameInput = document.getElementById("username");
                const loginButton = document.getElementById("submitButton");

                function toggleLoginButton() {
                    if (usernameInput.value.trim() !== "") {
                        loginButton.removeAttribute("disabled");
                    } else {
                        loginButton.setAttribute("disabled", "true");
                    }
                }

                usernameInput.addEventListener("input", toggleLoginButton);

                // Initial state check in case of autofill
                toggleLoginButton();
            });
        </script>
    </#if>
</@layout.registrationLayout>
