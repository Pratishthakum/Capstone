*** Settings ***
Documentation     TC-API-TF-01 Request Loan via UI.
Resource          ../../resources/keywords/common_keywords.robot
Resource          ../../resources/pages/login_page.robot
Resource          ../../resources/pages/request_loan_page.robot
Suite Setup       Load Environment
Test Setup        Open Application
Test Teardown    Close Application


*** Variables ***
${loan_amount}     1000
${down_payment}    100

*** Test Cases ***
TC-LOAN-UI-01 Request Loan via UI
     [Documentation]    Verify user can request loan successfully via UI.
     [Tags]  Regression  UI

     Login With Valid Credentials  ${USERNAME}  ${PASSWORD}
     Request Loan    ${loan_amount}    ${down_payment}
     Page Should Contain    Loan Request Processed