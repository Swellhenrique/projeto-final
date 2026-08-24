*** Settings ***
Library    AppiumLibrary


*** Variables ***
${MENU_BUTTON}       id=com.saucelabs.mydemoapp.android:id/menuIV

${CATALOG}           android=new UiSelector().text("Catalog")
${WEBVIEW}           android=new UiSelector().text("WebView")
${QR_CODE}           android=new UiSelector().text("QR Code Scanner")
${GEO_LOCATION}      android=new UiSelector().text("Geo Location")
${DRAWING}           android=new UiSelector().text("Drawing")
${ABOUT}             android=new UiSelector().text("About")
${RESET_APP}         android=new UiSelector().text("Reset App State")
${FINGERPRINT}       android=new UiSelector().text("FingerPrint")
${VIRTUAL_USB}       android=new UiSelector().text("Virtual USB")
${CRASH_APP}         android=new UiSelector().text("Crash app (debug)")
${LOGIN}             android=new UiSelector().text("Log In")


*** Keywords ***

Abrir Menu
    Wait Until Element Is Visible    ${MENU_BUTTON}
    Click Element    ${MENU_BUTTON}

Abrir Catalogo
    Wait Until Element Is Visible    ${CATALOG}
    Click Element    ${CATALOG}

Validar Opcoes Do Menu
    Wait Until Element Is Visible    ${CATALOG}
    Wait Until Element Is Visible    ${WEBVIEW}
    Wait Until Element Is Visible    ${QR_CODE}
    Wait Until Element Is Visible    ${GEO_LOCATION}
    Wait Until Element Is Visible    ${DRAWING}
    Wait Until Element Is Visible    ${ABOUT}
    Wait Until Element Is Visible    ${RESET_APP}
    Wait Until Element Is Visible    ${FINGERPRINT}
    Wait Until Element Is Visible    ${VIRTUAL_USB}
    Wait Until Element Is Visible    ${CRASH_APP}
    Swipe    start_x=392    start_y=1027    end_x=413    end_y=201
    Wait Until Element Is Visible    ${LOGIN}