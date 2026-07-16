package org.lockout;

import org.keycloak.common.util.ObjectUtil;
import org.keycloak.email.EmailTemplateProvider;
import org.keycloak.email.freemarker.beans.EventBean;
import org.keycloak.email.freemarker.beans.ProfileBean;
import org.keycloak.events.Errors;
import org.keycloak.events.Event;
import org.keycloak.events.EventListenerProvider;
import org.keycloak.events.EventType;
import org.keycloak.events.admin.AdminEvent;
import org.keycloak.models.ClientModel;
import org.keycloak.models.KeycloakSession;
import org.keycloak.models.RealmModel;
import org.keycloak.models.UserLoginFailureModel;
import org.keycloak.models.UserModel;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

public class LoginEventEmailListenerProvider implements EventListenerProvider {

    private static final String USER_TEMP_DISABLED_ERROR = Errors.USER_TEMPORARILY_DISABLED;
    private static final String LOCKOUT_NOTIFIED_ATTR = "lockoutEmailNotifiedFor";
    private static final String LOGIN_NOTIFIED_ATTR = "loginEmailNotifiedSession";
    private final KeycloakSession session;
    private final EmailTemplateProvider emailTemplateProvider;
    private static final Logger log = LoggerFactory.getLogger(LoginEventEmailListenerProvider.class);


    public LoginEventEmailListenerProvider(KeycloakSession session, EmailTemplateProvider emailTemplateProvider) {
        this.session = session;
        this.emailTemplateProvider = emailTemplateProvider;
    }

    @Override
    public void onEvent(Event event) {
        boolean isLogin = event.getType() == EventType.LOGIN;
        boolean isLockout = event.getType() == EventType.LOGIN_ERROR && USER_TEMP_DISABLED_ERROR.equals(event.getError());

        // Only successful logins and brute-force lockout errors trigger emails.
        if (!isLogin && !isLockout) {
            return;
        }

        RealmModel realm = session.getContext().getRealm();
        UserModel user = session.users().getUserById(realm, event.getUserId());

        if (user == null || user.getEmail() == null) {
            return;
        }

        // For successful logins, only notify once per user session. Silent SSO
        // re-authentication (e.g. frontend page reloads) fires a LOGIN event too,
        // but reuses the same session ID, while a genuine new sign-in creates a
        // new session.
        if (isLogin) {
            String sessionId = event.getSessionId();
            String alreadyNotifiedSession = user.getFirstAttribute(LOGIN_NOTIFIED_ATTR);

            if (sessionId != null && sessionId.equals(alreadyNotifiedSession)) {
                // Same SSO session - not a new sign-in, skip the email.
                return;
            }

            user.setSingleAttribute(LOGIN_NOTIFIED_ATTR, sessionId);
        }

        // For lockout events, only send once per lockout window. Keycloak keeps
        // failedLoginNotBefore constant for the duration of a given lockout and only
        // advances it once a *new* lockout starts, so it's a reliable dedupe key.
        if (isLockout) {
            UserLoginFailureModel failureModel = session.loginFailures().getUserLoginFailure(realm, user.getId());
            int notBefore = failureModel != null ? failureModel.getFailedLoginNotBefore() : 0;
            String alreadyNotifiedFor = user.getFirstAttribute(LOCKOUT_NOTIFIED_ATTR);

            if (alreadyNotifiedFor != null && alreadyNotifiedFor.equals(String.valueOf(notBefore))) {
                return;
            }

            user.setSingleAttribute(LOCKOUT_NOTIFIED_ATTR, String.valueOf(notBefore));
        }

        String bodyTemplate = isLockout ? "event-" + event.getType().toString().toLowerCase() + "_lock.ftl"
                : "event-" + event.getType().toString().toLowerCase() + ".ftl";

        String subject = toCamelCase(event.getType()) + "Subject";

        // Resolve the human-readable client (system) name rather than the raw clientId
        String clientName = event.getClientId();
        ClientModel client = realm.getClientByClientId(event.getClientId());
        if (client != null && client.getName() != null && !client.getName().isEmpty()) {
            clientName = client.getName();
        }

        Map<String, Object> attributes = new HashMap<>();
        attributes.put("event", new EventBean(event));
        attributes.put("user", new ProfileBean(user, session));
        attributes.put("eventType", event.getType().toString());
        attributes.put("ipAddress", event.getIpAddress());
        attributes.put("clientId", event.getClientId());
        attributes.put("clientName", formatClientName(clientName));
        attributes.put("timestamp", ZonedDateTime.now().format(DateTimeFormatter.RFC_1123_DATE_TIME));

        try {
            emailTemplateProvider.setRealm(realm)
                    .setUser(user)
                    .send(subject, Collections.singletonList(clientName), bodyTemplate, attributes);
        } catch (Exception e) {
            log.error("Failed to send email using template", e);
        }
    }

    @Override
    public void onEvent(AdminEvent event, boolean includeRepresentation) {
        //
    }

    @Override
    public void close() {
        //
    }
    private String toCamelCase(EventType event) {
        StringBuilder sb = new StringBuilder("event");
        for (String s : event.name().toLowerCase().split("_")) {
            sb.append(ObjectUtil.capitalize(s));
        }
        return sb.toString();
    }

    private String formatClientName(String rawName) {
        if (rawName == null || rawName.isBlank()) {
            return rawName;
        }
        int index = rawName.indexOf('-');
        String result = index == -1 ? rawName : rawName.substring(0, index);

        return result.toUpperCase();
    }

}