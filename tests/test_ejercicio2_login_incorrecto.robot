*** Settings ***
Documentation     Ejercicio 2 - Login Incorrecto
Resource          ../keywords/common_keywords.robot
Test Setup        Abrir Navegador Y Maximizar
Test Teardown     Cerrar Navegador

*** Test Cases ***
Login Con Credenciales Invalidas
    [Documentation]    Automatizar inicio de sesion invalido y validar mensaje de error.
    Ir A La Pagina De Login
    
    # Validacion 1: Verificar que el boton de Login esta visible antes de interactuar
    Element Should Be Visible    ${BTN_LOGIN}
    
    Ingresar Credenciales Y Entrar    ${INVALID_EMAIL}    ${INVALID_PASSWORD}
    
    # Validacion 2: Validar que aparezca el mensaje de error de credenciales
    Wait Until Page Contains Element    ${LBL_LOGIN_ERROR}    10s
    Element Should Be Visible           ${LBL_LOGIN_ERROR}
    Page Should Contain                 Your email or password is incorrect
    
    # Captura de pantalla
    Capture Page Screenshot             ejercicio2_login_incorrecto.png
