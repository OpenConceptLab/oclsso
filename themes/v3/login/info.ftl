<#import "template.ftl" as layout>
<#-- The app's home URL with "#/signin": every OCL web app starts sign-in from that route -->
<#assign appBaseUrl = ((client.baseUrl)!'')?keep_before("#")?remove_ending("/")>
<#assign signInUrl = (appBaseUrl?has_content && !appBaseUrl?contains("/realms/"))?then(appBaseUrl + "/#/signin", "")>
<#-- Keycloak asks for a click when a verification link opens in a browser without the sign-up session -->
<#assign confirmEmailPrefix = msg("confirmEmailAddressVerification", "@@email@@")?keep_before("@@email@@")>
<#assign isConfirmEmail = actionUri?has_content && !(requiredActions??) && message?? && confirmEmailPrefix?has_content && message.summary?starts_with(confirmEmailPrefix)>
<@layout.registrationLayout displayMessage=false; section>
    <#if section = "header">
        <#if messageHeader??>
        ${messageHeader}
        <#else>
        ${message.summary}
        </#if>
    <#elseif section = "form">
    <div id="kc-info-message">
        <p class="instruction">${message.summary}<#if requiredActions??><#list requiredActions>: <b><#items as reqActionItem>${msg("requiredAction.${reqActionItem}")}<#sep>, </#items></b></#list><#else></#if></p>
        <#if signInUrl?has_content && !actionUri?has_content && !(requiredActions??)>
            <div id="kc-form-buttons" class="${properties.kcFormGroupClass!}">
                <a id="kc-info-sign-in" href="${signInUrl}" class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!}">${msg("doLogIn")}</a>
            </div>
        </#if>
        <#if skipLink??>
        <#else>
            <#if pageRedirectUri?has_content>
                <p><a href="${pageRedirectUri}">${kcSanitize(msg("backToApplication"))?no_esc}</a></p>
            <#elseif actionUri?has_content>
                <p><a id="kc-info-proceed" href="${actionUri}">${kcSanitize(msg("proceedWithAction"))?no_esc}</a></p>
                <#if isConfirmEmail>
                    <script type="text/javascript">window.location.replace(document.getElementById("kc-info-proceed").href);</script>
                </#if>
            <#elseif (client.baseUrl)?has_content>
                <p><a href="${client.baseUrl}">${kcSanitize(msg("backToApplication"))?no_esc}</a></p>
            </#if>
        </#if>
    </div>
    </#if>
</@layout.registrationLayout>
