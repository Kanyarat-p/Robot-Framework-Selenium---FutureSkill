*** Settings ***
Library        SeleniumLibrary

*** Variables ***
${browser}    chrome
${url}        https://app.futureskill.co/login

*** Keywords ***



*** Test Cases ***
Open_browser
    Openbrowser     ${url}      ${browser}
    Click Element        xpath=//a[.//h6[text()='คลิกเพื่อสมัครสมาชิก']]
    Input Text            name=email    prae26507@gmail.com
    Input Text            name=firstName    Kantest
    Input Text            name=lastName     passja
    Input Text            name=phoneNumber    0837458812
    Input Text            name=newPassword    OPrae123456
    Input Text            name=confirmPassword    OPrae123456
    Click Button          name=consent
    Click Button          xpath=//button[text()="สมัครสมาชิก"]
    Sleep     60s
    Capture Page Screenshot
    Close Browser
    