package org.lockout;

import org.keycloak.Config;
import org.keycloak.email.EmailTemplateProvider;
import org.keycloak.events.EventListenerProvider;
import org.keycloak.events.EventListenerProviderFactory;
import org.keycloak.models.KeycloakSession;
import org.keycloak.models.KeycloakSessionFactory;

public class LoginEventEmailListenerProviderFactory implements EventListenerProviderFactory {

    private static final String PROVIDER_ID = "login-email-listener";

    @Override
    public EventListenerProvider create(KeycloakSession session) {
        EmailTemplateProvider emailTemplateProvider = session.getProvider(EmailTemplateProvider.class);
        return new LoginEventEmailListenerProvider(session, emailTemplateProvider);
    }

    @Override
    public void init(Config.Scope config) {
        // Intentionally no configuration: this listener only handles successful
        // logins and brute-force lockout errors, by design.
    }

    @Override
    public void postInit(KeycloakSessionFactory factory) {
    }

    @Override
    public void close() {
    }

    @Override
    public String getId() {
        return PROVIDER_ID;
    }
}