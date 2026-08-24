*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${TITULO_PRODUTO}    xpath=//span[@class="bgnone"]
${PRECO_PRODUTO}     css:div.productfilneprice
${ADD_TO_CART}       css:a.cart



*** Keywords ***

Validar Produto
    [Arguments]    ${product_name}
    Wait Until Element Is Visible    ${TITULO_PRODUTO}    10000ms
    Element Text Should Be    ${TITULO_PRODUTO}    ${product_name}


Validar Preco Do Produto
    [Arguments]    ${price}
    Wait Until Element Is Visible    ${PRECO_PRODUTO}    10000ms
    Element Text Should Be    ${PRECO_PRODUTO}    ${price}


Clicar No Botao Add To Cart
    Wait Until Element Is Visible    ${ADD_TO_CART}    10000ms
    Click Element    ${ADD_TO_CART}