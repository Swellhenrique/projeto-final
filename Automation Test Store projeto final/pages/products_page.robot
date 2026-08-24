*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${titulo_secao}    css:span.maintext


*** Keywords ***

Clicar No Produto
    [Arguments]    ${product_name}
    Wait Until Element Is Visible    ${titulo_secao}    10000ms
    Element Text Should Be    ${titulo_secao}    APPAREL & ACCESSORIES
    Click Element    xpath=//a[@title="${product_name}"]