*** Settings ***
library           SeleniumLibrary

Test Teardown    Close Browser

*** Variables ***

${url}    https://automationteststore.com/
${browser}    Chrome
${timeout}    10000ms

${test_product_name}    Designer Men Casual Formal Double Cuffs Grandad Band Collar Shirt Elegant Tie
${test_product_price}    $32.00
${test_product_quantity}
${SUCCESS_MESSAGE}    Your Order Has Been Processed!
${Login_Name}    yagovictor22
${Password}    Yagovictor22#

*** Test Cases ***
Fluxo completo de compra

    Dado que acesso o site Automation Test Store
    Quando clico para ir a pagina de login
    E preencho os campos de login e senha    ${Login_Name}    ${Password}
    E clico no botão de login
    Entao sou direcionado para a pagina Home com sucesso
    Quando clico para ir de Roupas e acessorios
    Entao visualizo a lista de produtos
    Quando clico no produto    ${TEST_PRODUCT_NAME}    ${TEST_PRODUCT_PRICE}
    Entao sou direcionado para a pagina do produto
    Quando clico em adicionar ao carrinho
    Entao sou direcionado para a pagina do carrinho
    E verifico se o produto foi adicionado ao carrinho
    Quando clico no botao de checkout
    Entao sou direcionado para a pagina de checkout
    E clico no botao de confirmar pedido
    Entao sou direcionado para a pagina de confirmacao do pedido
    Quando clico no botao de continuar
    Entao sou direcionado para a pagina inicial do site
    E clico no botao Account
    Entao clico no botao de logout


*** Keywords ***
Dado que acesso o site Automation Test Store
    Open Browser    ${url}    ${browser}
    Maximize Browser Window
    Set browser implicit wait    ${timeout}
    Wait Until Element Is Visible     css:a > img[title="Automation Test Store"]

Quando clico para ir a pagina de login
    Click Element    css:a[href*="account/login"]
    Wait Until Element Is Visible    css:span.maintext
    Element Text Should Be    css:span.maintext    ACCOUNT LOGIN

E preencho os campos de login e senha 
   [arguments]    ${username}    ${password}
   Input Text    id:loginFrm_loginname   ${username}
    Input Password    id:loginFrm_password    ${password}

E clico no botão de login
    Click Button    css:button[title="Login"]
    Wait Until Element Is Visible    css:span.maintext    10000ms
    Element Text Should Be    css:span.maintext    MY ACCOUNT

Entao sou direcionado para a pagina Home com sucesso
    Wait Until Element Is Visible    css:span.maintext    10000ms
    Element Text Should Be    css:span.maintext    MY ACCOUNT

Quando clico para ir de Roupas e acessorios
    Wait Until Element Is Visible    css:a[href*="path=68"]    ${timeout}
    Click Element                    css:a[href*="path=68"]
    
Entao visualizo a lista de produtos 
    Wait Until Element Is Visible    css:span.maintext    10000ms
    Element Text Should Be           css:span.maintext    APPAREL & ACCESSORIES

Quando clico no produto
    [Arguments]    ${product_name}    ${product_price}    
    Set Test Variable    ${test_product_name}    ${product_name}
    Set Test Variable    ${test_product_price}    ${product_price}
    Wait Until Element Is Visible    xpath://a[@class="prdocutname" and @title="${TEST_PRODUCT_NAME}"]    ${timeout}
    Click Element    xpath://a[@class="prdocutname" and @title="${TEST_PRODUCT_NAME}"]


Entao sou direcionado para a pagina do produto
    Wait Until Element Is Visible    xpath://span[normalize-space(.)="Latest Products"]    10000ms
    Element Text Should Be           xpath://span[normalize-space(.)="Latest Products"]    LATEST PRODUCTS
    Element Text Should Be    css:span.bgnone    ${test_product_name} 
    Element Text Should Be    css:div.productfilneprice    ${TEST_PRODUCT_PRICE}

Quando clico em adicionar ao carrinho 
    Click Element    css:a.cart

Entao sou direcionado para a pagina do carrinho 
    Wait Until Element Is Visible    css:span.maintext    10000ms
    Element Text Should Be    css:span.maintext    SHOPPING CART

E verifico se o produto foi adicionado ao carrinho 
    page should contain    ${test_product_name}
    page should contain    ${test_product_price}

Quando clico no botao de checkout
    Click Element    id:cart_checkout1

Entao sou direcionado para a pagina de checkout
    Wait Until Element Is Visible    css:span.maintext    10000ms
    Element Text Should Be    css:span.maintext    CHECKOUT CONFIRMATION

E clico no botao de confirmar pedido
    Click Element    id:checkout_btn
    
Entao sou direcionado para a pagina de confirmacao do pedido
    Wait Until Element Is Visible    css:span.maintext    10000ms    
    Element Text Should Be    css:span.maintext    CHECKOUT CONFIRMATION
    Element Should Be Visible    css:a[title="Continue"]

Quando clico no botao de continuar
    Wait Until Element Is Visible    css:a[title="Continue"]    10000ms
    Click Element    css:a[title="Continue"]

Entao sou direcionado para a pagina inicial do site
    Wait Until Element Is Visible    css:a > img[title="Automation Test Store"]    10000ms 

E clico no botao Account
    Wait Until Element Is Visible    css:a.menu_account    10000ms
    Click Element                    css:a.menu_account

Entao clico no botao de logout
    Click Link    Logoff