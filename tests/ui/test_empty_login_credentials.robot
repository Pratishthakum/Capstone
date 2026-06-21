*** Settings ***
Documentation     UI tests for negative login scenerios
Resource          ../../resources/keywords/common_keywords.robot
Resource          ../../resources/pages/login_page.robot
Resource          ../../resources/pages/negative_login_page.robot

Suite Setup       Load Environment
Test Setup        Open Application
Test Teardown    Close Application

*** Test Cases ***
TC-NEG-02 Login With Empty Credentials
    [Documentation]    Verify user cannot login with empty credentials.
    [Tags]  Regression  UI  Negative

    Verify Login Blocked For Empty Credentials
    Page Should Contain    Error