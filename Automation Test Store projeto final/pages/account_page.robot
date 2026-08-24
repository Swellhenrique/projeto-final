*** Settings ***
Library    SeleniumLibrary



*** Variables ***
${BOTAO_LOGOFF}    xpath=//a[contains(@href, 'rt=account/logout')]
${TITULO_ACCOUNT}    css:span.maintext


*** Keywords ***

Validar Pagina Account
    Wait Until Element Is Visible    ${TITULO_ACCOUNT}    10000ms
    Element Should Be Visible    ${TITULO_ACCOUNT}

Clicar No Logout
    Wait Until Page Contains Element      ${BOTAO_LOGOFF}    10000ms
    Click Link    Logoff

