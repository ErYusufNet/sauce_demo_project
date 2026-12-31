*** Settings ***
Resource         ../keywords/login.resource
Resource         ../keywords/inventory.resource
Test Setup       Open Shop
Test Teardown    Close All Browsers

*** Test Cases ***
TC3 - Inventory Page Requires Login
    [Tags]    TC3    smoke
    Go To Inventory Page
    Error Message Should Be Visible    ${LOGIN_REQUIRED_MESSAGE}
    Login Button Should Be Visible
    Product List Should Not Be Visible
