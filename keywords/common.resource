*** Settings ***
Library    SeleniumLibrary    timeout=10s

*** Variables ***
${URL}         https://www.saucedemo.com/
${BROWSER}     headlesschrome
${OPTIONS}     add_experimental_option("prefs", {"profile.password_manager_leak_detection": False})

*** Keywords ***
Open Shop
    Open Browser    ${URL}    ${BROWSER}    options=${OPTIONS}
    Set Window Size    1280    900

Click When Visible
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}
    Click Element    ${locator}

