*** Settings ***
Documentation     UI tests for ParaBank registration.
Resource          ../../resources/keywords/common_keywords.robot
Resource          ../../resources/pages/login_page.robot
Resource          ../../resources/pages/registration_page.robot
Suite Setup       Load Environment
Test Setup       Open Application
Test Teardown    Close Application

*** Test Cases ***
TC-REG-UI-01 Register New User Via UI
    [Documentation]    Verify user can register a new account successfully.
    [Tags]  Smoke  Regression  UI  Positive
    Register New User
    Page Should Contain    Welcome

