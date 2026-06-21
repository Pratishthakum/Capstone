*** Settings ***
Library     SeleniumLibrary
Resource    ../../variables/login_locators.robot
Resource    ../../variables/account_locators.robot

*** Keywords ***
Login Page Should Be Displayed
    Wait Until Page Contains Element    ${customer_login_title}
    Page Should Contain Element    ${login_username_input}
    Page Should Contain Element    ${login_password_input}
    Page Should Contain Element    ${login_button}

Enter Username
    [Arguments]    ${username}
    Wait Until Element Is Visible    ${login_username_input}
    Clear Element Text    ${login_username_input}
    Input Text    ${login_username_input}    ${username}

Enter Password
    [Arguments]    ${password}
    Wait Until Element Is Visible    ${login_password_input}
    Clear Element Text    ${login_password_input}
    Input Password    ${login_password_input}    ${password}

Click Login Button
    Click Button    ${login_button}

Login With Valid Credentials
    [Arguments]    ${username}   ${password}
    Login Page Should Be Displayed
    Enter Username    ${username}
    Enter Password    ${password}
    Wait Until Element Is Visible    ${login_button}
    Click Login Button

Account Overview Page Should Be Displayed
    Wait Until Page Contains Element    ${accounts_overview_title}

Logout From Application
    Wait Until Element Is Visible    ${logout_menu}
    Click Element    ${logout_menu}

