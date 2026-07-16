<#import "template.ftl" as layout>
<@layout.mainLayout active='password' bodyClass='password'; section>

    <div class="row">
        <div class="col-md-10">
            <h2>${msg("changePasswordHtmlTitle")}</h2>
        </div>
        <div class="col-md-2 subtitle">
            <span class="subtitle">${msg("allFieldsRequired")}</span>
        </div>
    </div>

    <form action="${url.passwordUrl}" class="form-horizontal" method="post">
        <input type="text" id="username" name="username" value="${(account.username!'')}" autocomplete="username" readonly="readonly" style="display:none;">

        <#if password.passwordSet>
            <div class="form-group">
                <div class="col-sm-2 col-md-2">
                    <label for="password" class="control-label">${msg("password")}</label>
                </div>

                <div class="col-sm-10 col-md-10">
                    <input type="password" class="form-control" id="password" name="password" autofocus autocomplete="current-password">
                </div>
            </div>
        </#if>

        <input type="hidden" id="stateChecker" name="stateChecker" value="${stateChecker}">

        <div class="form-group">
            <div class="col-sm-2 col-md-2">
                <label for="password-new" class="control-label">${msg("passwordNew")}</label>
            </div>

            <div class="col-sm-10 col-md-10">
                <input type="password" required class="form-control" id="password-new" name="password-new" autocomplete="new-password">
            </div>
        </div>

        <div class="form-group">
            <div class="col-sm-2 col-md-2">
                <label for="password-confirm" class="control-label" class="two-lines">${msg("passwordConfirm")}</label>
            </div>

            <div class="col-sm-10 col-md-10">
                <input type="password" required class="form-control" id="password-confirm" name="password-confirm" autocomplete="new-password">
            </div>
        </div>

        <div class="form-group">
            <div id="passwordError" class="error-message" style="color: red; margin-top: 5px;"></div>
        </div>

        <div class="form-group">
            <div id="kc-form-buttons" class="col-md-offset-2 col-md-10 submit">
                <div class="">
                    <button id="submitButton" type="submit" disabled class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonLargeClass!}" name="submitAction" value="Save">${msg("doSave")}</button>
                </div>
            </div>
        </div>
    </form>

          <script>
              document.addEventListener("DOMContentLoaded", function() {
                  const passwordInput = document.getElementById("password-new");
                  const confirmPasswordInput = document.getElementById("password-confirm");
                  const submitButton = document.getElementById("submitButton");
                  const passwordError = document.getElementById("passwordError");

                  function validatePassword(password) {
                      const hasMinLength = password.length >= 8;
                      const hasNumber = /\d/.test(password);
                      const hasCapital = /[A-Z]/.test(password);
                      const hasSpecialChar = /[!@#$%^&*()_+\-=\[\]{};':"\\|,.<>\/?]/.test(password);

                      return {
                          isValid: hasMinLength && hasNumber && hasCapital && hasSpecialChar,
                          errors: {
                              length: !hasMinLength,
                              number: !hasNumber,
                              capital: !hasCapital,
                              specialChar: !hasSpecialChar
                          }
                      };
                  }

                  function updateButtonState() {
                      const password = passwordInput.value.trim();
                      const confirmPassword = confirmPasswordInput.value.trim();

                      const validation = validatePassword(password);
                      const passwordsMatch = password === confirmPassword;

                      let errorMessage = "";
                      if (password && !validation.isValid) {
                          errorMessage = "Password must:";
                          if (validation.errors.length) errorMessage += "<br>- Be at least 8 characters";
                          if (validation.errors.number) errorMessage += "<br>- Contain at least one number";
                          if (validation.errors.capital) errorMessage += "<br>- Contain at least one capital letter";
                          if (validation.errors.specialChar) errorMessage += "<br>- Contain at least one special character";
                      }
                      if (confirmPassword && !passwordsMatch) {
                          errorMessage += (errorMessage ? "<br>" : "") + "- Passwords must match";
                      }

                      passwordError.innerHTML = errorMessage;
                      submitButton.disabled = !password || !confirmPassword || !validation.isValid || !passwordsMatch;
                  }

                  passwordInput.addEventListener("input", updateButtonState);
                  confirmPasswordInput.addEventListener("input", updateButtonState);

                  // Poll to catch browser autofill
                  let checks = 0;
                  const autofillPoller = setInterval(function () {
                      updateButtonState();
                      checks++;
                      if (checks >= 20) clearInterval(autofillPoller);
                  }, 100);
              });
          </script>

</@layout.mainLayout>
