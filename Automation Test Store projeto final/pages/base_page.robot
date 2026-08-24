*** Settings ***
Library    SeleniumLibrary
Library    DateTime

Resource    cart_page.robot
Resource    product_page.robot
Resource    products_page.robot
Resource    login_page.robot
Resource    home_page.robot
Resource    order_confirmation_page.robot
Resource    confirmation_page.robot
resource    account_page.robot

*** Variables ***
${timeout}    5000ms
${url}        https://automationteststore.com/
${browser}    Chrome
${date}


*** Keywords ***

Abrir navegador
    Register Keyword To Run On Failure    Tirar Screenshot
    Open Browser    url=${url}    browser=${browser}
    Maximize Browser Window
    Set Browser Implicit Wait    10000ms
    Wait Until Element Is Visible    css:a > img[title="Automation Test Store"]    ${timeout}


Fechar navegador
    Sleep    500ms
    Close Browser


Obter Data e hora
    ${date}=    Get Current Date
    ${date}=    Convert Date    ${date}    result_format=%Y.%m.%d_%H.%M.%S
    Set Global Variable    ${date}


Tirar Screenshot
    [Arguments]    ${screenshot_name}=falha
    ${date}=    Get Current Date
    ${date}=    Convert Date    ${date}    result_format=%Y.%m.%d_%H.%M.%S
    Set Global Variable    ${date}
    Capture Page Screenshot    screenshots/automationteststore/${date}/${TEST_NAME}/${screenshot_name}.png