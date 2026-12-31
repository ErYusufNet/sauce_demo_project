*** Settings ***
Resource    common.resource
Resource    inventory.resource

*** Variables ***
${USERNAME_FIELD}    css:[data-test="username"]
${PASSWORD_FIELD}    css:[data-test="password"]
${LOGIN_BUTTON}      css:[data-test="login-button"]
${VALID_PASSWORD}    secret_sauce
${LOGIN_ERROR}       css:[data-test="error"]
${LOCKED_OUT_MESSAGE}    Epic sadface: Sorry, this user has been locked out.
${LOGIN_REQUIRED_MESSAGE}    Epic sadface: You can only access '/inventory.html' when you are logged in.


*** Keywords ***
Log In As
    [Arguments]    ${user}
    Wait Until Element Is Visible    ${USERNAME_FIELD}
    Input Text    ${USERNAME_FIELD}    ${user}
    Input Password    ${PASSWORD_FIELD}    ${VALID_PASSWORD}
    Click When Visible    ${LOGIN_BUTTON}

Error Message Should Be Visible
    [Arguments]    ${message}
    Wait Until Element Is Visible    ${LOGIN_ERROR}
    Element Text Should Be    ${LOGIN_ERROR}    ${message}
Login Button Should Be Visible
    Wait Until Element Is Visible    ${LOGIN_BUTTON}


