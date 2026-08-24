*** Settings ***
Library    AppiumLibrary

*** Variables ***
${PRODUCT_NAME}       com.saucelabs.mydemoapp.android:id/productTV
${PRODUCT_PRICE}      id=com.saucelabs.mydemoapp.android:id/priceTV
${ADD_TO_CART}        accessibility_id=Tap to add product to cart

*** Keywords ***


Validar Nome Do Produto
    [Arguments]    ${expected_name}
    Element Text Should Be    ${PRODUCT_NAME}    ${expected_name}

Swipe Para Adicionar Ao Carrinho
    Swipe    start_x=392    start_y=1027    end_x=413    end_y=201

Validar Preco Do Produto
    [Arguments]    ${expected_price}
    Element Text Should Be    ${PRODUCT_PRICE}    ${expected_price}

Adicionar Produto Ao Carrinho
    Click Element    ${ADD_TO_CART}