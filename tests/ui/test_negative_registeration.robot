*** Settings ***
*** Settings ***
Documentation     UI tests for ParaBank registration.
Resource          ../../resources/keywords/common_keywords.robot
Resource          ../../resources/pages/login_page.robot
Resource          ../../resources/pages/negative_registration_page.robot
Suite Setup       Load Environment
Test Setup       Open Application
Test Teardown    Close Application

*** Test Cases ***
TC-REG-NEG-UI-01 Cannot Register New User Via UI – Blank Field
    [Documentation]    Verify user cannot register a new account successfully.
    [Tags]  Smoke  Regression  UI  Negative
    Register With Blank Field
    Page Should Not Contain    Welcome


TC-REG-NEG-UI-02 Cannot Register New User Via UI – Existing User
    [Documentation]    Verify user cannot register a new account successfully.
    [Tags]  Smoke  Regression  UI  Negative
    Register Existing User
    Page Should Not Contain    Welcome

TC-REG-NEG-UI-03 Cannot Register New User Via UI – Mismatched Passwords
     [Documentation]  Verify user cannot register a new account successfully.
     [Tags]  Smoke  Regression  UI  Negative
     Register With Mismatched Passwords
     Page Should Not Contain    Welcome

