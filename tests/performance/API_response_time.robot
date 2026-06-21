*** Settings ***
Resource  ../../resources/keywords/api_keywords.robot
Resource  ../../variables/api_variables.robot
Suite Setup  Load API Environment
Test Setup  Run Keywords  Create API Session  Clean DB

*** Test Cases ***
TC-PERF-01 API Response Time Under 2 Seconds
    [Tags]  API  Performance  Regression  Positive

    ${response}=  GET On Session  ${API_SESSION}  /customers/${customerId}/accounts
    ${body}  Set Variable  ${response.json()}
    Log To Console    ${body}
    Validate Status Code    ${response}    200
    Validate Response Time   ${response}
