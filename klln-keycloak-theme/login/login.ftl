<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=!messagesPerField.existsError('username','password') displayInfo=realm.password && realm.registrationAllowed && !registrationDisabled??; section>
    <#if section = "header">
    <#--  <div class="text-center my-3">
      <h2 class="title">${msg("loginAccountTitle")}</h2>
      <p class="f-14 form-label">Enter your username and password</p>
    </div>  -->

    <#elseif section = "form">
        <div class="text-center mb-3 fw-bold" style="color: var(--header-text-color);">Log in to your account</div>

        <form id="kc-form-login" onsubmit="login.disabled = true; return true;" action="${url.loginAction}"
              method="post">
            <#if !usernameHidden??>
                <div class="mb-3 ${properties.kcFormGroupClass!}">
                    <#--  <label
                      for="username"
                      class="form-label f-14"
                      aria-required="true"
                    ><#if !realm.loginWithEmailAllowed>${msg("username")}<#elseif !realm.registrationEmailAsUsername>${msg("usernameOrEmail")}<#else>${msg("email")}</#if>
                      <span class="text-danger">*</span></label
                    >  -->
                    <label
                            for="username"
                            class="form-label f-14"
                            aria-required="true"
                    ><#if !realm.loginWithEmailAllowed>${msg("username")}<#elseif !realm.registrationEmailAsUsername>${msg("username")}<#else>${msg("email")}</#if>
                        <span class="text-danger">*</span></label
                    >
                    <input name="username" id="username"
                           class="form-control form-control-lg" autofocus autocomplete="off"
                           pattern="\d{1,11}" maxlength="11" minlength="11"
                           oninput="this.value = this.value.replace(/[^0-9]/g, '').slice(0, 11)"
                           required
                           aria-invalid="<#if messagesPerField.existsError('username','password')>true</#if>"/>

                    <#if messagesPerField.existsError('username','password')>
                        <span id="input-error" class="${properties.kcInputErrorMessageClass!}"
                              aria-live="polite">
                                    ${kcSanitize(messagesPerField.getFirstError('username','password'))?no_esc}
                            </span>
                    </#if>
                </div>
            <#else>
                <div id="kc-username" class="${properties.kcFormGroupClass!}">
                    <label id="kc-attempted-username">${auth.attemptedUsername}</label>
                    <a id="reset-login" href="${url.loginRestartFlowUrl}">
                        <div class="kc-login-tooltip">
                            <i class="${properties.kcResetFlowIcon!}"></i>
                            <span class="kc-tooltip-text">Click here to login as another user</span>
                        </div>
                    </a>
                </div>
            </#if>
            <div class="mb-3 ${properties.kcFormGroupClass!}">
                <label
                        for="password"
                        class="form-label f-14"
                        aria-required="true"
                >
                    Password <span class="text-danger">*</span></label
                >
                <div class="input-group password-wrapper">
                    <input type="password" name="password" id="password" class="form-control form-control-lg"/>
                    <span id="password-toggle"  class="password-toggle input-group-addon btn btn-default" aria-label="Toggle password visibility">
                 <svg class="eye-icon eye-open" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"><path fill="currentColor" d="M12 9a3 3 0 0 1 3 3a3 3 0 0 1-3 3a3 3 0 0 1-3-3a3 3 0 0 1 3-3m0-4.5c5 0 9.27 3.11 11 7.5c-1.73 4.39-6 7.5-11 7.5S2.73 16.39 1 12c1.73-4.39 6-7.5 11-7.5M3.18 12a9.821 9.821 0 0 0 17.64 0a9.821 9.821 0 0 0-17.64 0"/></svg>
                 <svg class="eye-icon eye-closed" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"><path fill="currentColor" d="M2 5.27L3.28 4L20 20.72L18.73 22l-3.08-3.08c-1.15.38-2.37.58-3.65.58c-5 0-9.27-3.11-11-7.5c.69-1.76 1.79-3.31 3.19-4.54zM12 9a3 3 0 0 1 3 3a3 3 0 0 1-.17 1L11 9.17A3 3 0 0 1 12 9m0-4.5c5 0 9.27 3.11 11 7.5a11.8 11.8 0 0 1-4 5.19l-1.42-1.43A9.86 9.86 0 0 0 20.82 12A9.82 9.82 0 0 0 12 6.5c-1.09 0-2.16.18-3.16.5L7.3 5.47c1.44-.62 3.03-.97 4.7-.97M3.18 12A9.82 9.82 0 0 0 12 17.5c.69 0 1.37-.07 2-.21L11.72 15A3.064 3.064 0 0 1 9 12.28L5.6 8.87c-.99.85-1.82 1.91-2.42 3.13"/></svg>
             </span>
                </div>
                <#if usernameHidden?? && messagesPerField.existsError('username','password')>
                    <span id="input-error" class="${properties.kcInputErrorMessageClass!}"
                          aria-live="polite">
                                ${kcSanitize(messagesPerField.getFirstError('username','password'))?no_esc}
                        </span>
                </#if>
            </div>
            <div class="${properties.kcFormGroupClass!} ${properties.kcFormSettingClass!} mb-2">
                <div id="kc-form-options" class="text-end" style="font-size:14px;">
                    <#if realm.rememberMe && !usernameHidden??>
                        <div class="checkbox">
                            <label>
                                <#if login.rememberMe??>
                                    <input tabindex="3" id="rememberMe" name="rememberMe" type="checkbox"
                                           checked> <span
                                        class="">${msg("rememberMe")}</span>
                                <#else>
                                    <input tabindex="3" id="rememberMe" name="rememberMe"
                                           type="checkbox"> <span
                                        class="">${msg("rememberMe")}</span>
                                </#if>
                            </label>
                        </div>
                    </#if>
                    <div class="${properties.kcFormOptionsWrapperClass!}">
                        <#if realm.resetPasswordAllowed>
                            <span><a tabindex="5" class=""
                                     href="${url.loginResetCredentialsUrl}">${msg("doForgotPassword")}</a></span>
                        </#if>
                    </div>
                </div>
            </div>

            <div class="${properties.kcFormGroupClass!}" id="kc-form-buttons">
                <input type="hidden" id="id-hidden-input" name="credentialId"
                       <#if auth.selectedCredential?has_content>value="${auth.selectedCredential}"</#if>/>
                <button id="kc-login"
                        type="submit" tabindex="4"
                        disabled
                        class="btn mt-0 f-16 text-transform-uppercase ${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!}">
                    LOG IN
                </button>
            </div>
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
                    const passwordInput = document.getElementById('password');
                    const toggleButton = document.getElementById('password-toggle');

                    function toggleView() {
                        if (passwordInput.type === 'password') {
                            passwordInput.type = 'text';
                        } else {
                            passwordInput.type = 'password';
                        }
                    }
                    toggleButton.addEventListener('click', toggleView);
                });
            </script>
            <script>
                document.addEventListener("DOMContentLoaded", function () {
                    const usernameInput = document.getElementById("username"); // present only when username field is shown
                    const attemptedUsernameLabel = document.getElementById("kc-attempted-username"); // present only when usernameHidden branch is rendered
                    const passwordInput = document.getElementById("password");
                    const loginButton = document.getElementById("kc-login");

                    function toggleLoginButton() {
                        let usernameFilled;

                        if (usernameInput) {
                            // Normal branch: username input is on the page, check it directly
                            usernameFilled = usernameInput.value.trim() !== "";
                        } else if (attemptedUsernameLabel) {
                            // usernameHidden branch: validate the label actually has a value
                            usernameFilled = attemptedUsernameLabel.textContent.trim() !== "";
                        } else {
                            // Neither element exists — something's wrong, don't assume filled
                            usernameFilled = false;
                        }

                        const passwordFilled = passwordInput.value.trim() !== "";
                        loginButton.disabled = !(usernameFilled && passwordFilled);
                    }

                    if (usernameInput) {
                        usernameInput.addEventListener("input", toggleLoginButton);
                    }
                    passwordInput.addEventListener("input", toggleLoginButton);

                    let checks = 0;
                    const autofillPoller = setInterval(function () {
                        toggleLoginButton();
                        checks++;
                        if (checks >= 20) clearInterval(autofillPoller);
                    }, 100);
                });
            </script>
        </form>
    <#elseif section = "info" >
        <#if realm.password && realm.registrationAllowed && !registrationDisabled??>
            <div id="kc-registration-container">
                <div id="kc-registration">
                    <span>${msg("noAccount")} <a tabindex="6"
                                                 href="${url.registrationUrl}">${msg("doRegister")}</a></span>
                </div>
            </div>
        </#if>
    <#elseif section = "socialProviders" >
        <!-- Social providers -->
        <#if realm.password && social.providers??>
            <div id="kc-social-providers" class="${properties.kcFormSocialAccountSectionClass!}">
                <hr/>
                <h4>${msg("identity-provider-login-label")}</h4>

                <ul
                        class="${properties.kcFormSocialAccountListClass!} <#if social.providers?size gt 3>${properties.kcFormSocialAccountListGridClass!}</#if>">
                    <#list social.providers as p>
                        <a id="social-${p.alias}"
                           class="${properties.kcFormSocialAccountListButtonClass!} <#if social.providers?size gt 3>${properties.kcFormSocialAccountGridItem!}</#if>"
                           type="button" href="${p.loginUrl}">
                            <#if p.iconClasses?has_content>
                                <i class="${properties.kcCommonLogoIdP!} ${p.iconClasses!}" aria-hidden="true"></i>
                                <span
                                        class="${properties.kcFormSocialAccountNameClass!} kc-social-icon-text">${p.displayName!}</span>
                            <#else>
                                <span class="${properties.kcFormSocialAccountNameClass!}">${p.displayName!}</span>
                            </#if>
                        </a>
                    </#list>
                </ul>
            </div>
        </#if>
    </#if>

</@layout.registrationLayout>
