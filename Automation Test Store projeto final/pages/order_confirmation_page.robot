*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${txt_confirmation}    xpath=//span[@class="maintext"]
${btn_continue}    css:a[title="Continue"]
${Btn_CONFIRMAR_PEDIDO}    id=checkout_btn


*** Keywords ***

Validar Confirmacao Do Pedido
    Wait Until Element Is Visible    ${txt_confirmation}    10000ms
    Element Text Should Be    ${txt_confirmation}    CHECKOUT CONFIRMATION


Clicar Em Confirmar Pedido
    Wait Until Element Is Visible    ${Btn_CONFIRMAR_PEDIDO}    10s
    Click Element    ${Btn_CONFIRMAR_PEDIDO}


Clicar No Botao Continue
    Wait Until Element Is Visible    ${btn_continue}    10000ms
    Click Element    ${btn_continue}