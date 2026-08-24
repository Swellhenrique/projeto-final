*** Settings ***
Library    AppiumLibrary

*** Variables ***
${CART_ICON}      android=new UiSelector().className("android.widget.ImageView").instance(3)
${TOTAL_LABEL}    android=new UiSelector().text("Total:")
${TOTAL_PRICE}    id=com.saucelabs.mydemoapp.android:id/totalPriceTV

*** Keywords ***
Abrir Carrinho
    Click Element    ${CART_ICON}

Validar Valor Total
    [Arguments]    ${expected_total}
    Wait Until Element Is Visible    ${TOTAL_LABEL}
    Element Text Should Be    ${TOTAL_PRICE}    ${expected_total}