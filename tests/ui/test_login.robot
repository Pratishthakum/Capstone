*** Settings ***
Documentation     UI tests for ParaBank login.
Resource          ../../resources/keywords/common_keywords.robot
Resource          ../../resources/pages/login_page.robot
Suite Setup       Load Environment
Test Setup        Open Application
Test Teardown     Close Application


*** Test Cases ***
TC-LGN-01 Authenticate Login With Correct Credentials
    [Documentation]  Verify that the user is able to successfully log in
    [Tags]  Smoke  Regression  UI

    Login With Valid Credentials  ${USERNAME}  ${PASSWORD}
    Page Should Contain    Welcome

Logout From Application
    [Documentation]  Verify that the logged-in user is able to successfully logout from the application and is redirected back to the login page.
    Login With Valid Credentials  ${USERNAME}  ${PASSWORD}
    Wait Until Element Is Visible    ${logout_link}
    Click Element    ${logout_link}
    Page Should Contain Element    ${login_button}