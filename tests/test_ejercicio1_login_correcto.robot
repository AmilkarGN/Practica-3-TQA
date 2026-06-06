*** Settings ***
Documentation     Ejercicio 1 - Login Correcto
Resource          ../keywords/common_keywords.robot
Test Setup        Abrir Navegador Y Maximizar
Test Teardown     Cerrar Navegador

*** Test Cases ***
Login Con Credenciales Validas
    [Documentation]    Automatizar el inicio de sesión con credenciales válidas y validar acceso.
    Ir A La Pagina De Login
    
    # Validacion 1: Verificar que estamos en la pagina correcta de login
    Page Should Contain    Login to your account
    
    Ingresar Credenciales Y Entrar    ${VALID_EMAIL}    ${VALID_PASSWORD}
    
    # Validacion 2: Validar que el elemento de "Logged in as" es visible
    Wait Until Page Contains Element    ${LBL_LOGGED_IN}    10s
    Element Should Be Visible           ${LBL_LOGGED_IN}
    
    # Captura de pantalla
    Capture Page Screenshot             ejercicio1_login_correcto.png
