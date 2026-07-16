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
                <input name="username" id="username" value="${(login.username!'')}"
                       class="form-control form-control-lg" autofocus autocomplete="off"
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
          <input type="password" name="password" id="password" class="form-control form-control-lg"/>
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
                  class="btn mt-0 f-16 text-transform-uppercase ${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!}">
            LOG IN
          </button>
        </div>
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
