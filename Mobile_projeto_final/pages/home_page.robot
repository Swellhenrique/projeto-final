*** Settings ***
Library    AppiumLibrary


*** Variables ***
${LOGO}    id=com.saucelabs.mydemoapp.android:id/mTvTitle
${CATALOG}        android=new UiSelector().text("Catalog")
${MENU_BUTTON}       id=com.saucelabs.mydemoapp.android:id/menuIV
${BACKPACK}     android=new UiSelector().resourceId("com.saucelabs.mydemoapp.android:id/productIV").instance(0)
${PRODUTO_2}    android=new UiSelector().resourceId("com.saucelabs.mydemoapp.android:id/productIV").instance(2)

*** Keywords ***
Validar Logo
    Wait Until Element Is Visible    ${LOGO}

Selecionar Produto
    Wait Until Element Is Visible    ${MENU_BUTTON}
    Click Element    ${BACKPACK}


Selecionar Segundo Produto
    Click Element    ${PRODUTO_2}