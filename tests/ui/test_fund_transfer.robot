*** Settings ***
Documentation     UI test cases for executing fund transfer between accounts.
Resource          ../../resources/keywords/common_keywords.robot
Resource          ../../resources/pages/login_page.robot
Resource          ../../resources/pages/account_page.robot
Resource          ../../resources/pages/fund_transfer_page.robot
Suite Setup       Load Environment
Test Setup        Open Application
Test Teardown     Close Application

*** Test Cases ***
TC-TF-UI-01 Execute Fund Transfer Between Accounts via UI
    [Documentation]    Verify user can execute fund transfer between accounts successfully.
    [Tags]  Smoke  Regression  UI
    Login With Valid Credentials  ${USERNAME}  ${PASSWORD}
    ${Account1}=  Open New Savings Account
    Log To Console    ${Account1}
    ${Account2}=  Open New Savings Account
    ${Amount}=  Set Variable  100
    Execute Fund Transfer Between Accounts    ${Account1}    ${Account2}    ${Amount}
    Page Should Contain    Transfer Complete!






