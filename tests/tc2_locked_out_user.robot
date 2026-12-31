*** Settings ***
Resource         ../keywords/login.resource
Resource         ../keywords/inventory.resource
Test Setup       Open Shop
Test Teardown    Close All Browsers


*** Test Cases ***

TC2 - Locked Out User Cannot Log In
    [Tags]    TC2    smoke
    Log In As    locked_out_user
    Error Message Should Be Visible    ${LOCKED_OUT_MESSAGE}
    Product List Should Not Be Visible

