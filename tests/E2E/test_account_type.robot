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
TC-E2E-02 Create Account via UI and Validate Account Type via API
    [Tags]  E2E  UI  API  Smoke  Regression

    Login With Valid Credentials  ${USERNAME}  ${PASSWORD}

    ${new_number}=   Open New Checking Account
    Page Should Contain    Account Opened!

    ${response}=  GET On Session  ${API_SESSION}  /accounts/${new_number}
    ${body}=  Set Variable  ${response.text}
    ${type}=  Get From Dictionary    ${body}    type
    Should Be Equal As Strings    CHECKING    ${type}

