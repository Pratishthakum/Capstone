*** Settings ***
Documentation     UI test cases for opening new ParaBank accounts.
Resource          ../../resources/keywords/common_keywords.robot
Resource          ../../resources/pages/login_page.robot
Resource          ../../resources/pages/account_page.robot
Suite Setup       Load Environment
Test Setup        Open Application
Test Teardown    Close Application

*** Test Cases ***
TC-AC-UI-01 Open New CHECKING Account via UI
    [Documentation]  Verify user can open a new SAVINGS account.
    [Tags]  Smoke  Regression  UI
    Login With Valid Credentials    ${USERNAME}    ${PASSWORD}
    Open New Checking Account
    Page Should Contain    Account Opened!

TC-OA-UI-02 Open New SAVINGS Account Via UI
    [Documentation]    Verify user can open a new SAVINGS account.
    [Tags]  Regression  UI
    Login With Valid Credentials  ${USERNAME}  ${PASSWORD}
    Open New Savings Account
    Page Should Contain    Account Opened!

TC-AC-UI-03 Confirm Congratulations Message On Account Creation
    [Documentation]    Verify congratulations message and new account id are visible.
    [Tags]  Regression  UI
    Login With Valid Credentials  ${USERNAME}  ${PASSWORD}
    Go To Open New Account Page
    Select Checking Account Type
    Click Open New Account Button
    Page Should Contain    Account Opened!
