*** Settings ***
Library         SeleniumLibrary
Resource        ../variables/config_variables.robot

*** Keywords ***
Abrir Navegador Y Maximizar
    Set Screenshot Directory    ${CURDIR}/../screenshots
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Title Should Be    Automation Exercise
    Wait Until Page Contains Element    ${LNK_LOGIN}    10s

Ir A La Pagina De Login
    Click Element    ${LNK_LOGIN}
    Wait Until Page Contains Element    ${TXT_LOGIN_EMAIL}    10s
    Page Should Contain    Login to your account

Ingresar Credenciales Y Entrar
    [Arguments]    ${email}    ${password}
    Input Text      ${TXT_LOGIN_EMAIL}    ${email}
    Input Text      ${TXT_LOGIN_PASS}     ${password}
    Click Element   ${BTN_LOGIN}

Realizar Scroll Hacia Abajo
    Execute Javascript    window.scrollTo(0, document.body.scrollHeight)

Cerrar Navegador
    Close Browser
