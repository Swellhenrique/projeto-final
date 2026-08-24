*** Settings ***
Library    AppiumLibrary

*** Variables ***
${SAUCE_USERNAME}    Susumakan22
${REMOTE_URL}     https://${SAUCE_USERNAME}:%{SAUCE_ACCESS_KEY}@ondemand.us-west-1.saucelabs.com:443/wd/hub  

*** Keywords ***
Abrir Aplicativo
    Open Application    ${REMOTE_URL}
    ...    platformName=Android
    ...    appium:platformVersion=16.0
    ...    appium:deviceName=Android GoogleAPI Emulator
    ...    appium:deviceOrientation=portrait
    ...    appium:app=storage:filename=mda-2.2.0-25.apk
    ...    appium:appPackage=com.saucelabs.mydemoapp.android
    ...    appium:appActivity=com.saucelabs.mydemoapp.android.view.activities.SplashActivity
    ...    appium:automationName=UiAutomator2
    ...    browserName=
    ...    appium:ensureWebviewsHavePages=${True}
    ...    appium:nativeWebScreenshot=${True}
    ...    appium:newCommandTimeout=${3600}
    ...    appium:connectHardwareKeyboard=${True}

Fechar Aplicativo
    Close Application