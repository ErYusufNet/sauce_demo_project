*** Settings ***
Resource         ../keywords/login.resource
Resource         ../keywords/inventory.resource
Resource         ../keywords/cart.resource
Resource         ../keywords/checkout.resource
Test Setup       Open Shop
Test Teardown    Close All Browsers

*** Test Cases ***
Customer Can Complete A Purchase
    [Tags]    TC1    smoke
    Log In As    standard_user
    Inventory Page Should Be Open
    Add Backpack To Cart
    Add Bike Light To Cart
    Add T-Shirt To Cart
    Cart Badge Should Show    3
    Open Cart
    Cart Should Contain Product    Sauce Labs Backpack
    Cart Should Contain Product    Sauce Labs Bike Light
    Cart Should Contain Product    Sauce Labs Bolt T-Shirt
    Start Checkout
    Enter Customer Information    Yusuf    Er    12345
    Order Total Should Be Correct
    Finish Order
    Order Should Be Confirmed
    Cart Badge Should Not Be Visible