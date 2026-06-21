*** Settings ***
Library    RequestsLibrary
Library    Collections
Resource  ../../resources/keywords/api_keywords.robot
Resource  ../../variables/api_variables.robot

Suite Setup  Load Api Environment
Test Setup  Create API Session

*** Test Cases ***
TC-API-08 Transfer Funds via API Updates Balances
    [Tags]  API  Regression
    ${number1}=  Create Account Via API    12212    0    13344
    ${number2}=  Create Account Via API    12212    0    13344

    Log To Console    ${number1}
    Log To Console    ${number2}
    
    Transfer Funds Via API    ${number1}    ${number2}    100



