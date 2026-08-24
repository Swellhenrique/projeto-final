*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${MENU_LOGIN}       xpath=//a[contains(@href,"account/login")]
${MENU_APPAREL}    css:a[href*="path=68"]
${ACCOUNT_MENU}    css:a.menu_account


*** Keywords ***

Clicar Para Ir A Pagina De Login
    Wait Until Element Is Visible    ${MENU_LOGIN}    10000ms
    Click Element    ${MENU_LOGIN}
    


Clicar Para Ir De Roupas E Acessorios
    Wait Until Element Is Visible    ${MENU_APPAREL}    10000ms
    Click Element   css:a[href*="path=68"]
    Wait Until Element Is Visible    css:span.maintext    10000ms
    Element Text Should Be    css:span.maintext    APPAREL & ACCESSORIES

Clicar No Account
    Wait Until Element Is Visible    ${ACCOUNT_MENU}    10000ms 
    Click Element    ${ACCOUNT_MENU}
   