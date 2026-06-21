*** Settings ***
Library     SeleniumLibrary
Resource    ../../../Capstone/variables/account_locators.robot

*** Keywords ***
Go To Open New Account Page
    Wait Until Element Is Visible    ${open_new_account_menu}
    Click Element    ${open_new_account_menu}
    Wait Until Page Contains Element    ${open_account_title}

Select Checking Account Type
    Wait Until Element Is Visible    ${account_type_dropdown}
    Select From List By Label    ${account_type_dropdown}    CHECKING

Select Savings Account Type
    Wait Until Element Is Visible    ${account_type_dropdown}
    Select From List By Label    ${account_type_dropdown}    SAVINGS

Select Source Account
    Wait Until Element Is Visible    ${source_account_dropdown}
    Wait Until Keyword Succeeds    10s    1s  Select From List By Value  ${source_account_dropdown}  13344


Click Open New Account Button
    Click Element    ${open_new_account_button}

Open New Checking Account
    Go To Open New Account Page
    Select Checking Account Type
    Select Source Account
    Click Open New Account Button
    Page Should Contain    Account Opened
    Wait Until Element Is Visible    ${account_number}
    ${number}=  Get Text    ${account_number}
    Log To Console    ${number}
    RETURN  ${number}

Open New Savings Account
    Go To Open New Account Page
    Select Savings Account Type
    Select Source Account
    Click Open New Account Button
    Wait Until Element Is Visible    ${account_number}
    ${number}=  Get Text    ${account_number}
    Log To Console    ${number}
    RETURN  ${number}

Account Should Be Created Successfully
    Wait Until Element Is Visible    ${account_opened_title}
    Page Should Contain Element    ${congratulations_message}
    Page Should Contain Element    ${account_number}



