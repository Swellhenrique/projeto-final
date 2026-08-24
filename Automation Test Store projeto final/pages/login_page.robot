*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${MENSAGEM_LOGIN}    css:div.menu_text
${LOGO}              css:a > img[title="Automation Test Store"]


*** Keywords ***

Preencher Usuario
    [Arguments]    ${usuario}
    Input Text    id=loginFrm_loginname    ${usuario}


Preencher Senha
    [Arguments]    ${senha}
    Input Text    id=loginFrm_password    ${senha}


Clicar No Botao De Login
    Wait Until Element Is Visible    xpath=//button[@title="Login"]    10000ms
    Click Element    xpath=//button[@title="Login"]


Validar Login
    Wait Until Element Is Visible    ${MENSAGEM_LOGIN}    10000ms
    Element Should Contain    ${MENSAGEM_LOGIN}    Welcome back