*** Settings ***
Resource         ../keywords/login.resource
Resource         ../keywords/inventory.resource
Resource         ../keywords/cart.resource
Test Setup       Open Shop
Test Teardown    Close All Browsers

*** Test Cases ***
TC4 - Product Can Be Removed From Cart
    [Tags]    TC4
    Log In As    standard_user
    Inventory Page Should Be Open
    Add Backpack To Cart
    Add Bike Light To Cart
    Cart Badge Should Show    2
    Open Cart
    Cart Should Contain Product    Sauce Labs Backpack
    Cart Should Contain Product    Sauce Labs Bike Light
    Remove Backpack From Cart
    Cart Should Not Contain Product    Sauce Labs Backpack
    Cart Should Contain Product    Sauce Labs Bike Light
    Cart Badge Should Show    1
