<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=true; section>
    <#if section == "header">
        ${msg("alreadyLoggedInTitle")}
    <#elseif section == "form">
        <form id="kc-deny-session-form" class="${properties.kcFormClass!}"
              action="${url.loginAction}" method="post">
            <div class="${properties.kcFormGroupClass!}">

                <input class="${properties.kcButtonClass!} ${properties.kcButtonDefaultClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!}"
                       type="submit" name="retry" value="${msg("doTryAgain")}"/>

                <#if allowTerminate?? && allowTerminate>
                    <input class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!}"
                           type="submit" name="terminate" value="${msg("terminateOtherSessionsBtn")}"/>
                </#if>

            </div>
        </form>
    </#if>
</@layout.registrationLayout>
