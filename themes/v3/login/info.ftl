<#import "template.ftl" as layout>
<#-- The app's home URL with "#/signin": every OCL web app starts sign-in from that route -->
<#assign appBaseUrl = ((client.baseUrl)!'')?keep_before("#")?remove_ending("/")>
<#assign signInUrl = (appBaseUrl?has_content && !appBaseUrl?contains("/realms/"))?then(appBaseUrl + "/#/signin", "")>
<#assign showSignIn = signInUrl?has_content && !actionUri?has_content && !(requiredActions??)>
<#-- A verification link opened without the sign-up session needs a person to confirm; show a clear button, never auto-follow -->
<#assign confirmEmailPrefix = msg("confirmEmailAddressVerification", "@@email@@")?keep_before("@@email@@")>
<#assign isConfirmEmail = actionUri?has_content && !(requiredActions??) && message?? && confirmEmailPrefix?has_content && message.summary?starts_with(confirmEmailPrefix)>
<#-- These pages' sentence already says what happened, so the heading is a short title instead of a repeat -->
<#assign isEmailVerified = message?? && msg("emailVerifiedMessage")?has_content && message.summary?starts_with(msg("emailVerifiedMessage"))>
<#assign isAccountUpdated = message?? && msg("accountUpdatedMessage")?has_content && message.summary?starts_with(msg("accountUpdatedMessage"))>
<@layout.registrationLayout displayMessage=false; section>
    <#if section = "header">
        <#-- A short heading: the body already names the address -->
        <#if isConfirmEmail>
        ${msg("emailVerifyTitle")}
        <#elseif isEmailVerified>
        ${msg("emailVerifiedTitle")}
        <#elseif isAccountUpdated>
        ${msg("passwordChangedTitle")}
        <#elseif messageHeader??>
        ${messageHeader}
        <#else>
        ${message.summary}
        </#if>
    <#elseif section = "form">
    <div id="kc-info-message">
        <p class="instruction">${message.summary}<#if requiredActions??><#list requiredActions>: <b><#items as reqActionItem>${msg("requiredAction.${reqActionItem}")}<#sep>, </#items></b></#list><#else></#if></p>
        <#if showSignIn>
            <div id="kc-form-buttons" class="${properties.kcFormGroupClass!}">
                <a id="kc-info-sign-in" href="${signInUrl}" class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!}">${msg("doLogIn")}</a>
            </div>
        </#if>
        <#if skipLink??>
        <#else>
            <#-- Sign In already leads to the app, so no "Back to Application" next to it -->
            <#if pageRedirectUri?has_content && !showSignIn>
                <p><a href="${pageRedirectUri}">${kcSanitize(msg("backToApplication"))?no_esc}</a></p>
            <#elseif isConfirmEmail>
                <div id="kc-form-buttons" class="${properties.kcFormGroupClass!}">
                    <a id="kc-info-verify-email" href="${actionUri}" class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!}">${msg("verifyEmailButton")}</a>
                </div>
            <#elseif actionUri?has_content>
                <p><a href="${actionUri}">${kcSanitize(msg("proceedWithAction"))?no_esc}</a></p>
            <#elseif (client.baseUrl)?has_content && !showSignIn>
                <p><a href="${client.baseUrl}">${kcSanitize(msg("backToApplication"))?no_esc}</a></p>
            </#if>
        </#if>
    </div>
    </#if>
</@layout.registrationLayout>
