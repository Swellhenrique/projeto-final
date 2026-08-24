*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${TXT_CARRINHO}       xpath=//span[@class="maintext"]
${PRODUCT_NAME}       Jersey Cotton Striped Polo Shirt
${TOTAL_CARRINHO}     xpath=//span[@class="bold totalamout"]


*** Keywords ***

Validar Tela Do Carrinho
    Wait Until Element Is Visible    ${TXT_CARRINHO}    10000ms
    Element Text Should Be    ${TXT_CARRINHO}    SHOPPING CART

Validar Produto No Carrinho
    [Arguments]    ${produto}

    ${quantidade}=    Get Element Count    xpath=//a[contains(@href,"product_id=")]

    Log    PRODUTOS ENCONTRADOS NO CARRINHO: ${quantidade}

    ${textos}=    Get WebElements    xpath=//a[contains(@href,"product_id=")]

    FOR    ${elemento}    IN    @{textos}
        ${texto}=    Get Text    ${elemento}
        Log    PRODUTO ENCONTRADO: ${texto}
    END

Validar Total Do Carrinho
    [Arguments]    ${total}
    Wait Until Element Is Visible    ${TOTAL_CARRINHO}    10000ms
    Element Text Should Be    ${TOTAL_CARRINHO}    ${total}