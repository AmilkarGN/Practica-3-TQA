*** Variables ***
${URL}                  https://automationexercise.com
${BROWSER}              Headless Chrome
${VALID_EMAIL}          testuser12345@gmail.com
${VALID_PASSWORD}       123456
${INVALID_EMAIL}        usuario_invalido@test.com
${INVALID_PASSWORD}     claveIncorrecta
${SUBSCRIPTION_EMAIL}   suscripcion_test@test.com

# Locators Login
${LNK_LOGIN}            xpath=//a[contains(@href, '/login')]
${TXT_LOGIN_EMAIL}      xpath=//input[@data-qa='login-email']
${TXT_LOGIN_PASS}       xpath=//input[@data-qa='login-password']
${BTN_LOGIN}            xpath=//button[@data-qa='login-button']
${LBL_LOGGED_IN}        xpath=//a[contains(text(), 'Logged in as')]
${LBL_LOGIN_ERROR}      xpath=//p[contains(text(), 'incorrect')]

# Locators Suscripción
${TXT_SUBSCRIBE_EMAIL}  xpath=//input[@id='susbscribe_email']
${BTN_SUBSCRIBE}        xpath=//button[@id='subscribe']
${LBL_SUBSCRIBE_MSG}    xpath=//div[contains(text(), 'You have been successfully subscribed!')]
