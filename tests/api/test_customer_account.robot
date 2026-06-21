*** Settings ***
Library    RequestsLibrary
Library    Collections
Resource  ../../resources/keywords/api_keywords.robot
Resource  ../../variables/api_variables.robot

Suite Setup  Load Api Environment
Test Setup  Create API Session

*** Test Cases ***
TC-API-02 GET Customer Accounts Validate Status Code
   [Tags]  API  Smoke  Regression

    ${response}=  Get On Session  ${API_SESSION}  /customers/${customer_id}/accounts
    ${body}=  Set Variable  ${response.text}
    Log To Console    ${body}
    Validate Status Code    ${response}  200



