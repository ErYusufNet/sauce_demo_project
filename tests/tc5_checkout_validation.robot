*** Settings ***
Resource         ../keywords/login.resource
Resource         ../keywords/inventory.resource
Resource         ../keywords/cart.resource
Resource         ../keywords/checkout.resource
Test Setup       Open Shop
Test Teardown    Close All Browsers

*** Test Cases ***
TC5 - Checkout Requires All Customer Information
    [Tags]    TC5
    Log In As    standard_user
    Inventory Page Should Be Open
    Add Backpack To Cart
    Open Cart
    Start Checkout
    Checkout Should Be Rejected    ${EMPTY}    Er    12345    ${FIRST_NAME_REQUIRED_MESSAGE}
    Checkout Should Be Rejected    Yusuf    ${EMPTY}    12345    ${LAST_NAME_REQUIRED_MESSAGE}
    Checkout Should Be Rejected    Yusuf    Er    ${EMPTY}    ${POSTAL_CODE_REQUIRED_MESSAGE}

*** Keywords ***
Checkout Should Be Rejected
    [Arguments]    ${first}    ${last}    ${postal}    ${message}
    Open Empty Checkout Form
    Enter Customer Information    ${first}    ${last}    ${postal}
    Error Message Should Be Visible    ${message}
    Order Overview Should Not Be Open