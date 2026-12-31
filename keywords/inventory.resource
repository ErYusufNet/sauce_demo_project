*** Settings ***
Resource    common.resource

*** Variables ***
${PRODUCT_LIST}      css:[data-test="inventory-list"]
${ADD_BACKPACK}      css:[data-test="add-to-cart-sauce-labs-backpack"]
${ADD_BIKE_LIGHT}    css:[data-test="add-to-cart-sauce-labs-bike-light"]
${ADD_TSHIRT}        css:[data-test="add-to-cart-sauce-labs-bolt-t-shirt"]
${CART_BADGE}        css:[data-test="shopping-cart-badge"]
${CART_LINK}         css:[data-test="shopping-cart-link"]

*** Keywords ***
Inventory Page Should Be Open
    Wait Until Element Is Visible    ${PRODUCT_LIST}

Add Backpack To Cart
    Click When Visible    ${ADD_BACKPACK}

Add Bike Light To Cart
    Click When Visible    ${ADD_BIKE_LIGHT}

Add T-Shirt To Cart
    Click When Visible    ${ADD_TSHIRT}

Cart Badge Should Show
    [Arguments]    ${count}
    Wait Until Element Is Visible    ${CART_BADGE}
    Element Text Should Be    ${CART_BADGE}    ${count}

Cart Badge Should Not Be Visible
    Wait Until Page Does Not Contain Element    ${CART_BADGE}

Open Cart
    Click When Visible    ${CART_LINK}

Product List Should Not Be Visible
    Page Should Not Contain Element    ${PRODUCT_LIST}
Go to Inventory Page
    Go To    ${URL}inventory.html