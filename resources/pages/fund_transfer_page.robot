*** Settings ***
Library     SeleniumLibrary
Resource    ../pages/account_page.robot
Resource    ../../variables/account_locators.robot
Resource    ../../variables/fund_transfer_locators.robot

*** Keywords ***
Execute Fund Transfer Between Accounts
    [Arguments]  ${Account1}  ${Account2}  ${Amount}
    Wait Until Element Is Visible    ${transfer_funds_menu}
    Click Element    ${transfer_funds_menu}

    Page Should Contain Element    ${transfer_page_heading}
    Input Text    ${amount_input}    ${Amount}

    Wait Until Keyword Succeeds    10s    1s  Select From List By Value    ${from_account_dropdown}    ${Account1}

    Wait Until Keyword Succeeds    10s    1s  Select From List By Value   ${to_account_dropdown}    ${Account2}

    Wait Until Element Is Visible    ${transfer_button}
    Click Element    ${transfer_button}


