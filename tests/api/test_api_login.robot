*** Settings ***
Library    RequestsLibrary
Library    Collections
Resource  ../../resources/keywords/api_keywords.robot

Suite Setup  Load Api Environment
Test Setup  Create API Session

*** Test Cases ***

TC-API-01 Test Login via API
    [Tags]  API  Smoke  Regression
    ${response}=  GET On Session  ${API_SESSION}  /login/${username}/${password}
    ${body}=  Set Variable  ${response.text}
    Log To Console    ${body}
    Validate Status Code    ${response}  200











