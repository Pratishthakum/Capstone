*** Settings ***
Documentation     UI tests for negative login scenarios in ParaBank.
Resource          ../../resources/keywords/common_keywords.robot
Resource          ../../resources/pages/login_page.robot
Resource          ../../variables/negative_login_locators.robot

*** Keywords ***

Verify Login Rejection For Incorrect Password
    Input Text    ${username_textbox}    Pratishtha
    Input Text    ${password_textbox}    1234pass
    Wait Until Element Is Visible    ${login_button}
    Click Element    ${login_button}

Verify Login Blocked For Empty Credentials
    Wait Until Element Is Visible    ${login_button}
    Click Element    ${login_button}







