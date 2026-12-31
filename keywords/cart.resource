*** Settings ***
Resource    common.resource

*** Variables ***
${CART_LIST}          css:[data-test="cart-list"]
${CHECKOUT_BUTTON}    css:[data-test="checkout"]
${REMOVE_BACKPACK}    css:[data-test="remove-sauce-labs-backpack"]


*** Keywords ***
Cart Should Contain Product
    [Arguments]    ${product}
    Wait Until Element Contains    ${CART_LIST}    ${product}

Start Checkout
    Click When Visible    ${CHECKOUT_BUTTON}

Remove Backpack From Cart
    Click When Visible    ${REMOVE_BACKPACK}

Cart Should Not Contain Product
    [Arguments]    ${product}
    Wait Until Element Does Not Contain    ${CART_LIST}    ${product}