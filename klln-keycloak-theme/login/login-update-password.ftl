<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=!messagesPerField.existsError('password','password-confirm'); section>
    <#if section = "header">
        ${msg("updatePasswordTitle")}
    <#elseif section = "form">
        <form id="kc-passwd-update-form" class="${properties.kcFormClass!}" action="${url.loginAction}" method="post">
            <input type="text" id="username" name="username" value="${username}" autocomplete="username"
                   readonly="readonly" style="display:none;"/>
            <input type="password" id="password" name="password" autocomplete="current-password" style="display:none;"/>

            <div class="${properties.kcFormGroupClass!}">
                <div class="${properties.kcLabelWrapperClass!}">
                    <label for="password-new" class="${properties.kcLabelClass!}">${msg("passwordNew")}</label>
                </div>
                <div class="${properties.kcInputWrapperClass!} input-group password-wrapper">
                    <input type="password" id="password-new" name="password-new" class="${properties.kcInputClass!}"
                           autofocus autocomplete="new-password" required
                           aria-invalid="<#if messagesPerField.existsError('password','password-confirm')>true</#if>"
                    />

                    <span id="password-new-toggle" class="password-toggle input-group-addon btn btn-default" aria-label="Toggle password visibility">
                        <svg class="eye-icon eye-open" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"><path fill="currentColor" d="M12 9a3 3 0 0 1 3 3a3 3 0 0 1-3 3a3 3 0 0 1-3-3a3 3 0 0 1 3-3m0-4.5c5 0 9.27 3.11 11 7.5c-1.73 4.39-6 7.5-11 7.5S2.73 16.39 1 12c1.73-4.39 6-7.5 11-7.5M3.18 12a9.821 9.821 0 0 0 17.64 0a9.821 9.821 0 0 0-17.64 0"/></svg>
                        <svg class="eye-icon eye-closed" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"><path fill="currentColor" d="M2 5.27L3.28 4L20 20.72L18.73 22l-3.08-3.08c-1.15.38-2.37.58-3.65.58c-5 0-9.27-3.11-11-7.5c.69-1.76 1.79-3.31 3.19-4.54zM12 9a3 3 0 0 1 3 3a3 3 0 0 1-.17 1L11 9.17A3 3 0 0 1 12 9m0-4.5c5 0 9.27 3.11 11 7.5a11.8 11.8 0 0 1-4 5.19l-1.42-1.43A9.86 9.86 0 0 0 20.82 12A9.82 9.82 0 0 0 12 6.5c-1.09 0-2.16.18-3.16.5L7.3 5.47c1.44-.62 3.03-.97 4.7-.97M3.18 12A9.82 9.82 0 0 0 12 17.5c.69 0 1.37-.07 2-.21L11.72 15A3.064 3.064 0 0 1 9 12.28L5.6 8.87c-.99.85-1.82 1.91-2.42 3.13"/></svg>
                    </span>

                    <#if messagesPerField.existsError('password')>
                        <span id="input-error-password" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                            ${kcSanitize(messagesPerField.get('password'))?no_esc}
                        </span>
                    </#if>
                </div>
            </div>

            <div class="${properties.kcFormGroupClass!}">
                <div class="${properties.kcLabelWrapperClass!}">
                    <label for="password-confirm" class="${properties.kcLabelClass!}">${msg("passwordConfirm")}</label>
                </div>
                <div class="${properties.kcInputWrapperClass!} input-group password-wrapper">
                    <input type="password" id="password-confirm" name="password-confirm"
                           class="${properties.kcInputClass!}"
                           autocomplete="new-password" required
                           aria-invalid="<#if messagesPerField.existsError('password-confirm')>true</#if>"
                    />
                    <span id="password-confirm-toggle" class="password-toggle input-group-addon btn btn-default" aria-label="Toggle password visibility">
                        <svg class="eye-icon eye-open" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"><path fill="currentColor" d="M12 9a3 3 0 0 1 3 3a3 3 0 0 1-3 3a3 3 0 0 1-3-3a3 3 0 0 1 3-3m0-4.5c5 0 9.27 3.11 11 7.5c-1.73 4.39-6 7.5-11 7.5S2.73 16.39 1 12c1.73-4.39 6-7.5 11-7.5M3.18 12a9.821 9.821 0 0 0 17.64 0a9.821 9.821 0 0 0-17.64 0"/></svg>
                        <svg class="eye-icon eye-closed" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"><path fill="currentColor" d="M2 5.27L3.28 4L20 20.72L18.73 22l-3.08-3.08c-1.15.38-2.37.58-3.65.58c-5 0-9.27-3.11-11-7.5c.69-1.76 1.79-3.31 3.19-4.54zM12 9a3 3 0 0 1 3 3a3 3 0 0 1-.17 1L11 9.17A3 3 0 0 1 12 9m0-4.5c5 0 9.27 3.11 11 7.5a11.8 11.8 0 0 1-4 5.19l-1.42-1.43A9.86 9.86 0 0 0 20.82 12A9.82 9.82 0 0 0 12 6.5c-1.09 0-2.16.18-3.16.5L7.3 5.47c1.44-.62 3.03-.97 4.7-.97M3.18 12A9.82 9.82 0 0 0 12 17.5c.69 0 1.37-.07 2-.21L11.72 15A3.064 3.064 0 0 1 9 12.28L5.6 8.87c-.99.85-1.82 1.91-2.42 3.13"/></svg>
                    </span>

                    <#if messagesPerField.existsError('password-confirm')>
                        <span id="input-error-password-confirm" class="${properties.kcInputErrorMessageClass!}" aria-live="polite">
                            ${kcSanitize(messagesPerField.get('password-confirm'))?no_esc}
                        </span>
                    </#if>

                </div>
            </div>

            <div class="${properties.kcFormGroupClass!}">
                <div id="passwordError" class="error-message" style="color: red; margin-top: 5px;"></div>
            </div>

            <div class="${properties.kcFormGroupClass!}">
                <div id="kc-form-options" class="${properties.kcFormOptionsClass!}">
                    <div class="${properties.kcFormOptionsWrapperClass!}">
                        <#if isAppInitiatedAction??>
                            <div class="checkbox">
                                <label><input type="checkbox" id="logout-sessions" name="logout-sessions" value="on" checked> ${msg("logoutOtherSessions")}</label>
                            </div>
                        </#if>
                    </div>
                </div>

                <div id="kc-form-buttons" class="${properties.kcFormButtonsClass!}">
                    <#if isAppInitiatedAction??>
                        <input class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonLargeClass!}" type="submit" value="${msg("doSubmit")}" />
                        <button class="${properties.kcButtonClass!} ${properties.kcButtonDefaultClass!} ${properties.kcButtonLargeClass!}" type="submit" name="cancel-aia" value="true" />${msg("doCancel")}</button>
                    <#else>
                        <input id="submitButton" disabled class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!}" type="submit" value="${msg("doSubmit")}" />
                    </#if>
                </div>
            </div>
        </form>

                <style>
                    .password-wrapper {
                      position: relative;
                    }

                    .password-toggle:hover {
                        color: #495057;
                    }

                    .password-toggle {
                        display: flex;
                        vertical-align: middle;
                    }

                    .password-toggle svg {
                        width: 20px;
                        height: 20px;
                        vertical-align: middle;
                    }

                    .password-toggle .eye-closed {
                        display: none;
                    }

                    input[type="text"] ~ .password-toggle .eye-open {
                        display: none;
                    }

                    input[type="text"] ~ .password-toggle .eye-closed {
                        display: block;
                    }
                </style>


        <script>
            document.addEventListener("DOMContentLoaded", function() {
                const passwordNewInput = document.getElementById('password-new');
                const toggleNewButton = document.getElementById('password-new-toggle');
                const passwordConfirmInput = document.getElementById('password-confirm');
                const toggleConfirmButton = document.getElementById('password-confirm-toggle');
                const submitButton = document.getElementById("submitButton");
                const passwordError = document.getElementById("passwordError");

                // Password visibility toggles
                toggleNewButton.addEventListener('click', function() {
                    passwordNewInput.type = passwordNewInput.type === 'password' ? 'text' : 'password';
                });
                toggleConfirmButton.addEventListener('click', function() {
                    passwordConfirmInput.type = passwordConfirmInput.type === 'password' ? 'text' : 'password';
                });

                // Validation (only runs if submitButton exists — not in isAppInitiatedAction flow)
                if (submitButton) {
                    function validatePassword(password) {
                        return {
                            isValid: password.length >= 8 && /\d/.test(password) && /[A-Z]/.test(password) && /[!@#$%^&*()_+\-=\[\]{};':"\\|,.<>\/?]/.test(password),
                            errors: {
                                length: password.length < 8,
                                number: !/\d/.test(password),
                                capital: !/[A-Z]/.test(password),
                                specialChar: !/[!@#$%^&*()_+\-=\[\]{};':"\\|,.<>\/?]/.test(password)
                            }
                        };
                    }

                    function updateButtonState() {
                        const password = passwordNewInput.value.trim();
                        const confirmPassword = passwordConfirmInput.value.trim();
                        const validation = validatePassword(password);
                        const passwordsMatch = password === confirmPassword;

                        let errorMessage = "";
                        if (password && !validation.isValid) {
                            errorMessage = "Password must:";
                            if (validation.errors.length) errorMessage += "<br>- Be at least 8 characters";
                            if (validation.errors.number) errorMessage += "<br>- Contain at least one number";
                            if (validation.errors.capital) errorMessage += "<br>- Contain at least one capital letter";
                            if (validation.errors.specialChar) errorMessage += "<br>- Contain at least one special character";
                        }
                        if (confirmPassword && !passwordsMatch) {
                            errorMessage += (errorMessage ? "<br>" : "") + "- Passwords must match";
                        }

                        passwordError.innerHTML = errorMessage;
                        submitButton.disabled = !password || !confirmPassword || !validation.isValid || !passwordsMatch;
                    }

                    passwordNewInput.addEventListener("input", updateButtonState);
                    passwordConfirmInput.addEventListener("input", updateButtonState);

                    // Poll to catch browser autofill
                    let checks = 0;
                    const autofillPoller = setInterval(function () {
                        updateButtonState();
                        checks++;
                        if (checks >= 20) clearInterval(autofillPoller);
                    }, 100);
                }
            });
        </script>
    </#if>
</@layout.registrationLayout>
