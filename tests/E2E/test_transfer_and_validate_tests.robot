*** Settings ***
Resource  ../../resources/pages/login_page.robot
Resource  ../../resources/pages/registration_page.robot
Resource  ../../resources/pages/account_page.robot
Resource    ../../resources/keywords/api_keywords.robot
Resource  ../../resources/keywords/common_keywords.robot

Suite Setup  Run Keywords  Load Environment  Load API Environment
Test Setup  Run Keywords  Open Application  Create API Session
Test Teardown  Close Application

*** Test Cases ***
TC-E2E-03 UI Fund Transfer and Validate Balance Delta via API
    [Tags]  E2E  UI  API  Regression

    Login With Valid Credentials  ${USERNAME}  ${PASSWORD}

    ${number1}=   Open New Checking Account
    Page Should Contain    Account Opened!

    ${number2}=   Open New Checking Account
    Page Should Contain    Account Opened!

    ${response1}=  GET On Session  ${API_SESSION}  /accounts/${number1}
    ${response2}=  GET On Session  ${API_SESSION}  /accounts/${number2}

    ${body1}=  Set Variable  ${response1.text}
    ${body2}=  Set Variable  ${response2.text}

    ${amount_1}=  Get From Dictionary    ${body1}    balance
    ${amount_2}=  Get From Dictionary    ${body2}    balance
    ${amount}=  Set Variable  100

    Transfer Funds Via API  ${number2}  ${number1}  ${amount}

    ${response1}=  GET On Session  ${API_SESSION}  /accounts/${number1}
    ${body}=  Set Variable  ${response1.text}
    ${after_amount1}=  Get From Dictionary    ${body}    balance
    ${before_amount1}  Evaluate    ${amount_1}+${amount}
    Should Be Equal As Integers    ${after_amount1}    ${before_amount1}

    ${response2}=  GET On Session  ${API_SESSION}  /accounts/${number2}
    ${body}=  Set Variable  ${response2.text}
    ${after_amount2}=  Get From Dictionary    ${body}    balance
    ${before_amount2}  Evaluate    ${amount_2}-${amount}
    Should Be Equal As Integers    ${after_amount2}    ${before_amount2}