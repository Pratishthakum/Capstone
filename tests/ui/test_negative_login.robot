*** Settings ***
Documentation     UI tests for negative login scenerios
Resource          ../../resources/keywords/common_keywords.robot
Resource          ../../resources/pages/login_page.robot
Resource          ../../resources/pages/negative_login_page.robot
Suite Setup       Load Environment
Test Setup        Open Application
Test Teardown     Close Application

*** Test Cases ***
TC-NEG-01 Login With Invalid Credentials
    [Documentation]    Verify user cannot login with invalid credentials.
    [Tags]  Smoke  Regression  UI  Negative
    Verify Login Rejection For Incorrect Password
    Page Should Contain    Error
    

