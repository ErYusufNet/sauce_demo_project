*** Settings ***
Resource    common.resource

*** Variables ***
${FIRST_NAME_FIELD}     css:[data-test="firstName"]
${LAST_NAME_FIELD}      css:[data-test="lastName"]
${POSTAL_CODE_FIELD}    css:[data-test="postalCode"]
${CONTINUE_BUTTON}      css:[data-test="continue"]
${SUBTOTAL_LABEL}       css:[data-test="subtotal-label"]
${TAX_LABEL}            css:[data-test="tax-label"]
${TOTAL_LABEL}          css:[data-test="total-label"]
${FINISH_BUTTON}        css:[data-test="finish"]
${CONFIRMATION}         css:[data-test="complete-header"]
${FIRST_NAME_REQUIRED_MESSAGE}     Error: First Name is required
${LAST_NAME_REQUIRED_MESSAGE}      Error: Last Name is required
${POSTAL_CODE_REQUIRED_MESSAGE}    Error: Postal Code is required

*** Keywords ***
Enter Customer Information
    [Arguments]    ${first}    ${last}    ${postal}
    Wait Until Element Is Visible    ${FIRST_NAME_FIELD}
    Input Text    ${FIRST_NAME_FIELD}    ${first}
    Input Text    ${LAST_NAME_FIELD}    ${last}
    Input Text    ${POSTAL_CODE_FIELD}    ${postal}
    Click When Visible    ${CONTINUE_BUTTON}

Get Amount
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}
    ${text}=    Get Text    ${locator}
    ${amount}=    Evaluate    float($text.split('$')[1])
    RETURN    ${amount}

Order Total Should Be Correct
    ${subtotal}=    Get Amount    ${SUBTOTAL_LABEL}
    ${tax}=    Get Amount    ${TAX_LABEL}
    ${total}=    Get Amount    ${TOTAL_LABEL}
    ${expected}=    Evaluate    $subtotal + $tax
    Should Be Equal As Numbers    ${total}    ${expected}    precision=2

Finish Order
    Click When Visible    ${FINISH_BUTTON}

Order Should Be Confirmed
    Wait Until Element Contains    ${CONFIRMATION}    Thank you for your order

Order Overview Should Not Be Open
    Page Should Not Contain Element    ${FINISH_BUTTON}


Open Empty Checkout Form
    Go To    ${URL}checkout-step-one.html