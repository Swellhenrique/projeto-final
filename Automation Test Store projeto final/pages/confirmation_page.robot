*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${BTN_checkout}    id=cart_checkout1


*** Keywords ***
    
Clicar No Botao De Checkout
    Wait Until Element Is Visible    ${BTN_checkout}    10000ms
    Click Element    ${BTN_checkout}