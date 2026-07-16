# Keycloak Login &amp; Lockout Notifications

Custom Keycloak SPIs that add two things native Keycloak doesn't offer:

1. **A clear lockout message on the login page** — replaces the deliberately generic "Invalid username or password" shown to brute-force-locked accounts.
2. **Branded email alerts** — one email per new sign-in session, and one email per brute-force lockout window (deduplicated, no spam).

Built and tested on **Keycloak 25** (Quarkus). The SPI hooks used are unchanged through Keycloak 26.x.

## What's inside

| Component | Type | Provider ID |
|---|---|---|
| `CustomizedUserNamePasswordForm` | Authenticator (browser flow) | `custom-auth-username-password-form` |
| `LoginEventEmailListenerProvider` | Event listener | `login-email-listener` |

```
├── build.gradle.kts
├── settings.gradle.kts
├── src/main/java/org/lockout/
│   ├── CustomizedUserNamePasswordForm.java
│   ├── CustomizedUserNamePasswordFormFactory.java
│   ├── LoginEventEmailListenerProvider.java
│   └── LoginEventEmailListenerProviderFactory.java
├── src/main/resources/META-INF/services/
│   ├── org.keycloak.authentication.AuthenticatorFactory
│   └── org.keycloak.events.EventListenerProviderFactory
└── themes/hvas/email/
    ├── theme.properties
    ├── html/
    │   ├── event-login.ftl
    │   └── event-login_error_lock.ftl
    └── messages/
        └── messages_en.properties
```

## Deploy

Verify both provider IDs appear under **Server Info → Provider Info** before configuring anything.

## Configure (Admin Console)

1. **SMTP** — Realm Settings → Email: host, port, from address, auth credentials. Test connection (your admin user needs an email set).
2. **Event listener** — Realm Settings → Events → Event listeners: add `login-email-listener`.
3. **Brute force** — Realm Settings → Security defenses: enable Brute Force Detection, set max failures and wait increment. Leave Permanent Lockout **off**.
4. **Browser flow** — Authentication → Flows: duplicate the browser flow, **delete** the stock Username Password Form, add **Customized Username Password Form** as Required, bind the flow. One credential form per flow — the custom form replaces the stock one, it doesn't sit alongside it.
5. **Email theme** — Realm Settings → Themes: set Email theme to `hvas`.
