*** Settings ***
Library     SeleniumLibrary
Resource    ../../variables/request_loan_locators.robot


*** Keywords ***
Request Loan
    [Arguments]    ${loan_amount}    ${down_payment}
    Wait Until Element Is Visible    ${request_loan_menu}
    Click Element    ${request_loan_menu}
    Page Should Contain Element    ${request_loan_heading}

    Clear Element Text    ${loan_amount_input}
    Input Text    ${loan_amount_input}    ${loan_amount}

    Clear Element Text    ${down_payment_input}
    Input Text    ${down_payment_input}    ${down_payment}

    Wait Until Element Is Visible    ${apply_now_button}
    Click Element    ${apply_now_button}

