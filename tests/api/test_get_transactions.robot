*** Settings ***
Library    RequestsLibrary
Library    Collections
Resource  ../../resources/keywords/api_keywords.robot
Resource  ../../variables/api_variables.robot

Suite Setup  Load Api Environment
Test Setup  Create API Session

*** Test Cases ***
TC-API-04 GET Transactions by Account ID
      [Tags]  API  Smoke  Regression
      ${response}=  GET On Session  ${API_SESSION}  /accounts/${account_id}/transactions
      ${body}=  Set Variable  ${response.text}
      Log To Console    ${body}
      Validate Status Code    ${response}    200
