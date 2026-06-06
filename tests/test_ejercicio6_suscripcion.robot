*** Settings ***
Documentation     Ejercicio 6 - Suscripcion
Resource          ../keywords/common_keywords.robot
Test Setup        Abrir Navegador Y Maximizar
Test Teardown     Cerrar Navegador

*** Test Cases ***
Registrar Correo En Suscripcion
    [Documentation]    Registrar un correo electronico en la seccion de suscripcion y validar el mensaje de exito.
    Realizar Scroll Hacia Abajo
    
    # Validacion 1: Verificar que el input de suscripcion esta visible
    Wait Until Page Contains Element    ${TXT_SUBSCRIBE_EMAIL}    10s
    Element Should Be Visible           ${TXT_SUBSCRIBE_EMAIL}
    
    Input Text       ${TXT_SUBSCRIBE_EMAIL}    ${SUBSCRIPTION_EMAIL}
    Click Element    ${BTN_SUBSCRIBE}
    
    # Validacion 2: Validar el mensaje de exito
    Wait Until Page Contains Element    ${LBL_SUBSCRIBE_MSG}    10s
    Element Should Be Visible           ${LBL_SUBSCRIBE_MSG}
    Page Should Contain                 You have been successfully subscribed!
    
    # Captura de pantalla
    Capture Page Screenshot             ejercicio6_suscripcion.png
