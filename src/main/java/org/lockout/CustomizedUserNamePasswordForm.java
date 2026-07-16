package org.lockout;

import org.keycloak.authentication.authenticators.browser.UsernamePasswordForm;
import org.keycloak.services.messages.Messages;


public class CustomizedUserNamePasswordForm extends UsernamePasswordForm {

    @Override
    protected String disabledByBruteForceError() {
        return Messages.ACCOUNT_TEMPORARILY_DISABLED;
    }

    @Override
    protected String disabledByBruteForceFieldError(){
        return null;
    }
}