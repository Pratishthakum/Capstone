*** Settings ***
Library    SeleniumLibrary
Resource    ../pages/account_page.robot
Resource    ../../variables/account_locators.robot
Resource    ../../variables/fund_transfer_locators.robot

*** Keywords ***
Conduct Transfer Using Standard Amount
    [Arguments]    ${amount}
    Open New Savings Account
    Wait Until Element Is Visible    ${new_account_id}
    ${destination_account}=    Get Text    ${new_account_id}

    Wait Until Element Is Visible    ${transfer_funds_menu}
    Click Element    ${transfer_funds_menu}

    Page Should Contain Element    ${transfer_page_heading}
    Clear Element Text    ${amount_input}
    Input Text    ${amount_input}    ${amount}

    Select From List By Index    ${from_account_dropdown}    0
    Select From List By Index    ${to_account_dropdown}    1

    Wait Until Element Is Visible    ${transfer_button}
    Click Element    ${transfer_button}
    Page Should Contain Element    ${transfer_complete_heading}





