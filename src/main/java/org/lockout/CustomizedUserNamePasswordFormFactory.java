package org.lockout;

import org.keycloak.authentication.Authenticator;
import org.keycloak.authentication.authenticators.browser.UsernamePasswordFormFactory;
import org.keycloak.models.KeycloakSession;

public class CustomizedUserNamePasswordFormFactory extends UsernamePasswordFormFactory {
    public static final String PROVIDER_ID = "custom-auth-username-password-form";
    public static final CustomizedUserNamePasswordForm SINGLETON = new CustomizedUserNamePasswordForm();

    @Override
    public String getDisplayType() {
        return "Customized Username Password Form";
    }

    @Override
    public String getHelpText() {
        return "Customized Username Password Form with account lockout after certain failed attempts(configurable in brute force), automatic restoration after certain amount of minutes(configurable in brute force), user notifications for lockouts, and email alerts for successful logins and lockouts.";
    }

    @Override
    public Authenticator create(KeycloakSession session) {
        return SINGLETON;
    }

    @Override
    public String getId() {
        return PROVIDER_ID;
    }
}